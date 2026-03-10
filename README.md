# TaskApp - Flutter Task Management

A comprehensive Task Management application built with **Flutter** and **Firebase**, utilizing **GetX** for state management and **Firebase Realtime Database (REST API)** for data persistence.
## 🚀 App Screenshots

<p align="center">
  <img src="https://github.com/user-attachments/assets/4cdbc7e7-6a3a-4c11-a2a0-e97af04c6479" width="250"/>
  <img src="https://github.com/user-attachments/assets/b37027f5-83eb-4c51-b59d-2c0d549de98f" width="250"/>
  <img src="https://github.com/user-attachments/assets/cc14a6de-4815-4080-ba36-62057dc11337" width="250"/>
</p>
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

  ```

5.  **Run the app**:
    ```bash
    flutter run
    ```
