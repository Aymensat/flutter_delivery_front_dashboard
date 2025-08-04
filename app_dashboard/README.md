# Food Delivery Admin Dashboard

This is a Flutter-based admin dashboard for a food delivery service in Tunisia. It provides administrators with the tools to manage users, restaurants, foods, orders, and view analytics.

## Getting Started

### Prerequisites

- Flutter SDK (version 3.8.1 or higher)
- An emulator or physical device running Android or iOS
- A running instance of the backend server

### Installation

1.  Clone the repository:
    ```sh
    git clone https://github.com/your-username/your-repo-name.git
    ```
2.  Install dependencies:
    ```sh
    flutter pub get
    ```
3.  Run the app:
    ```sh
    flutter run
    ```

## Current Features

The following features are implemented and functional:

-   **Authentication:** Secure login for administrators.
-   **Dashboard:** A summary view of key metrics, including total users, orders, revenue, and restaurants.
-   **Analytics:** A dedicated screen with detailed analytics and charts.
-   **User Management:** View a list of all users in the system.
-   **Restaurant Management:** View a list of all restaurants.
-   **Food Management:** View a list of all food items.
-   **Order Management:** View a list of all orders and their details.
-   **Deliveries:** View a list of all deliveries.

## Missing Features

The following features are planned but not yet implemented:

-   **Payments:** The payments screen is a placeholder and does not yet display payment information.
-   **Feedback:** The feedback screen is a placeholder.
-   **Route Optimization:** The route optimization screen is a placeholder.
-   **Settings:** The settings screen is a placeholder.
-   **CRUD Operations:** While the app can display data from the backend, there is no functionality to create, update, or delete users, restaurants, foods, or orders.

## Potential Improvements

### UI/UX

-   **Dashboard:** The dashboard could be enhanced with more interactive charts and a better layout.
-   **Data Tables:** The lists of users, restaurants, foods, and orders could be improved with sorting, filtering, and pagination.
-   **Image Handling:** The app currently displays images from the network, but it could be improved with better placeholder images and error handling.
-   **Dark Mode:** The app does not currently support dark mode.

### Functionality

-   **Real-time Updates:** The app could be improved with real-time updates using WebSockets.
-   **Push Notifications:** The app could send push notifications to administrators when new orders are placed.
-   **Offline Support:** The app does not currently support offline mode.
-   **Testing:** The app has minimal testing and would benefit from more unit and widget tests.

## Project Structure

The project is organized into the following directories:

-   `lib/api`: Contains the `api_service.dart` file, which handles all communication with the backend.
-   `lib/auth`: Contains the `auth_service.dart` file, which handles user authentication.
-   `lib/models`: Contains the data models for the app.
-   `lib/screens`: Contains the UI screens for the app.
-   `lib/widgets`: Contains reusable widgets, such as the app drawer.