# TaskApp - Flutter Task Management

A comprehensive Task Management application built with **Flutter** and **Firebase**, utilizing **GetX** for state management and **Firebase Realtime Database (REST API)** for data persistence.

## 🚀 Features

-   **Authentication**: Secure login and sign-up using Firebase Auth, including **Google Sign-In**.
-   **Task Management**:
    -   Create, read, update, and delete (CRUD) tasks.
    -   Task priorities with visual indicators.
    -   Completion status tracking.
    -   Cloud synchronization via **Firebase Realtime Database REST API**.
-   **Theming**: Support for both **Light** and **Dark** modes, handled reactively with GetX.
-   **Networking**: Robust API provider using the `http` package for RESTful communication.
-   **Responsiveness**: Designed to work seamlessly across mobile platforms.

## 🛠️ Tech Stack

-   **Framework**: [Flutter](https://flutter.dev)
-   **State Management**: [GetX](https://pub.dev/packages/get)
-   **Authentication**: [Firebase Auth](https://firebase.google.com/docs/auth)
-   **Database**: [Firebase Realtime Database](https://firebase.google.com/docs/database) (Interfaced via REST API)
-   **Networking**: [http](https://pub.dev/packages/http)
-   **Dependency Injection**: GetX Dependency Manager

## 📂 Project Structure

-   `lib/apis/`: Contains `ApiProvider` for RESTful communication with Firebase.
-   `lib/constant/`: Project-wide constants including API endpoints and strings.
-   `lib/models/`: Data models (e.g., `Task`).
-   `lib/modules/`: Feature-based modules (Auth, Task, Theme, Splash).
-   `lib/services/`: Core services (AuthService, NetworkService).
-   `lib/routes/`: App routing configuration.

## ⚙️ Setup & Configuration

### Prerequisites
-   Flutter SDK (^3.11.1)
-   Firebase Account & Project

### Installation

1.  **Clone the repository**:
    ```bash
    git clone [repository-url]
    cd taskapp
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Firebase Configuration**:
    -   Place your `google-services.json` in `android/app/`.
    -   Place your `GoogleService-Info.plist` in `ios/Runner/`.
    -   Update `lib/firebase_options.dart` if necessary.

4.  **Database Configuration**:
    -   Enable **Realtime Database** in your Firebase Console.
    -   Update the `baseUrl` in `lib/constant/app_string.dart` with your database URL:
        ```dart
        static const baseUrl = "https://your-project-id.firebaseio.com";
        ```

5.  **Run the app**:
    ```bash
    flutter run
    ```

## 📝 API Endpoints (RTDB REST)

The application interacts with Firebase Realtime Database using the following REST structure:

-   **Create**: `POST /tasks.json`
-   **Read**: `GET /tasks.json`
-   **Update**: `PATCH /tasks/{taskId}.json`
-   **Delete**: `DELETE /tasks/{taskId}.json`
