import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:nutrivision/core/error/app_failure.dart';
import 'package:nutrivision/core/error/app_result.dart';
import 'package:nutrivision/core/error/failure_code.dart';


Future<AppResult<void>> checkInternetConnection() async {
  try {
    final hasInternetAccess = await InternetConnection().hasInternetAccess;
    if (hasInternetAccess) return const Success<void>(null);

    return const Err<void>(AppFailure(code: FailureCode.network));
  } catch (error) {
    return Err<void>(
      AppFailure(
        code: FailureCode.network,
        debugDetails: 'Internet check failed (${error.runtimeType}).',
      ),
    );
  }
}
