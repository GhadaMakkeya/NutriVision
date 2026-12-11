// Intended path: lib/features/chat/presentation/screens/chat_history_screen.dart
//
// Chat History screen — reads the user's chats live from Firestore and
// opens one when tapped. This is screen 1 of the 3 Figma screens
// (AI Chat / Chat History / Healthy Alternatives).
//
// Firestore structure (exactly as required by the official plan):
//   users/{userId}/chats/{chatId}
//     title: string
//     createdAt: Timestamp
//     updatedAt: Timestamp
//
// It uses ONLY FirestoreService (already registered in GetIt) and
// FirebaseAuthService.currentUser.uid. It does NOT create chats, send
// messages, or touch meals, profiles, or ImageBB — that belongs to the
// AI Chat screen, which is a separate step.
//
// Wiring:
//   * onOpenChat: pass a callback that opens the AI Chat screen with the
//     tapped chatId, e.g. (chatId) => Navigator.push(...AiChatScreen(chatId: chatId)).
//     Until the AI Chat screen exists, pass null and tapping a row does nothing.
//   * New chats are created from the AI Chat screen (first message -> title),
//     not from here, so there is no "new chat" button on this screen.
//   * Date formatting is done by hand on purpose: the project does not
//     depend on `intl` yet, so no new package is needed for this screen.
//   * Long-press (or the trailing menu) offers Rename and Delete.
//     Delete asks for confirmation first and removes the chat AND all of
//     its messages through FirestoreService.deleteChat.

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:nutrivision/core/services/firebase/firebase_auth_service.dart';
import 'package:nutrivision/core/services/firebase/firestore_service.dart';
import 'package:nutrivision/features/chat/data/models/chat_models.dart';

class ChatHistoryScreen extends StatefulWidget {
  const ChatHistoryScreen({
    super.key,
    this.onOpenChat,
  });

  /// Called with the chatId when the user taps a chat row.
  /// Wire it to the AI Chat screen when that screen exists.
  final ValueChanged<String>? onOpenChat;

  @override
  State<ChatHistoryScreen> createState() => _ChatHistoryScreenState();
}

class _ChatHistoryScreenState extends State<ChatHistoryScreen> {
  late final FirestoreService _firestore;
  late final String _userId;

  @override
  void initState() {
    super.initState();
    _firestore = GetIt.instance<FirestoreService>();
    _userId = GetIt.instance<FirebaseAuthService>().currentUser!.uid;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat History'),
      ),
      body: StreamBuilder<List<Chat>>(
        stream: _firestore.watchChats(_userId),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _ErrorView(
              message: 'Could not load your chats. Please try again.',
              onRetry: () => setState(() {}),
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final chats = snapshot.data!;
          if (chats.isEmpty) {
            return const _EmptyView();
          }
          return ListView.builder(
            itemCount: chats.length,
            itemBuilder: (context, index) {
              final chat = chats[index];
              return ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.chat_bubble_outline),
                ),
                title: Text(
                  chat.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                // Same format as the Figma screenshot: Dec 7, 2026 • 07:06 PM
                subtitle: Text(
                  chat.updatedAt == null
                      ? ''
                      : _formatDate(chat.updatedAt!),
                ),
                trailing: PopupMenuButton<_ChatAction>(
                  onSelected: (action) {
                    switch (action) {
                      case _ChatAction.rename:
                        _showRenameDialog(chat);
                      case _ChatAction.delete:
                        _showDeleteDialog(chat);
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: _ChatAction.rename,
                      child: Text('Rename'),
                    ),
                    PopupMenuItem(
                      value: _ChatAction.delete,
                      child: Text('Delete'),
                    ),
                  ],
                ),
                onTap: widget.onOpenChat == null
                    ? null
                    : () => widget.onOpenChat!(chat.id),
                onLongPress: () => _showDeleteDialog(chat),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _showRenameDialog(Chat chat) async {
    final controller = TextEditingController(text: chat.title);
    final newTitle = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename chat'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Chat title'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (newTitle == null || newTitle.isEmpty || newTitle == chat.title) {
      return;
    }
    await _runWithErrorSnack(() => _firestore.updateChatTitle(
          userId: _userId,
          chatId: chat.id,
          title: newTitle,
        ));
  }

  Future<void> _showDeleteDialog(Chat chat) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this chat?'),
        content: Text(
          '"${chat.title}" and all of its messages will be deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _runWithErrorSnack(() => _firestore.deleteChat(
          userId: _userId,
          chatId: chat.id,
        ));
  }

  Future<void> _runWithErrorSnack(Future<void> Function() action) async {
    try {
      await action();
    } on FirestoreServiceException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Something went wrong (${e.code.name}).')),
      );
    }
  }
}

enum _ChatAction { rename, delete }

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.chat_bubble_outline, size: 56),
            SizedBox(height: 16),
            Text(
              'No chats yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Start a new chat from the AI Chat screen and it will show up here.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Formats a date like the Figma screenshot: "Dec 7, 2026 • 07:06 PM".
/// Done by hand so this screen needs no `intl` dependency.
String _formatDate(DateTime date) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final hour12 = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final period = date.hour < 12 ? 'AM' : 'PM';
  final minute = date.minute.toString().padLeft(2, '0');
  final hour = hour12.toString().padLeft(2, '0');
  return '${months[date.month - 1]} ${date.day}, ${date.year} • $hour:$minute $period';
}
