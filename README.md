# NutriVision

## Configure the AI workflow URL

The app uses [`flutter_dotenv`](https://pub.dev/packages/flutter_dotenv) to read
`AI_WORKFLOW_BASE_URL` from a root-level `.env` file. Create a file named `.env`
in the project root with this value:

```dotenv
AI_WORKFLOW_BASE_URL=workflow_url
```

The app appends its meal analysis, chat, and alternatives workflow paths to this
base URL. Keep `.env` on your machine; it is ignored by Git and bundled as a
Flutter asset.

## Run the app

```sh
flutter pub get
flutter run
```

## Project resources

[Project files](https://drive.google.com/drive/folders/1ac01qw5YPW838PPDyba4u7mTEZhLVC8P)
