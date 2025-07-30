# Project Goal
Our goal is to build a complete and functional Flutter dashboard/admin app for a food delivery service tailored for Tunisia. The UI and buttons can be in English.

# Current State & Key Files
- **OpenAPI Specification:** The source of truth for the backend API is `lib/openapi-v4.yaml`. This file is up-to-date.
- **Main Application Logic:** `lib/main.dart`
- **API Service:** `lib/api/api_service.dart` handles all communication with the backend.
- **Models:** All data models are in the `lib/models/` directory.
- **Screens:** UI screens are located in the `lib/screens/` directory.

# Development Guidelines
- This `GEMINI.md` file serves as my memory. I will add to it as we build new features.
- Most files I need are under the `lib` folder.
- I will refer to `lib/openapi-v4.yaml` for the API specification.
- I will use extensive `debugPrint` logging to help with debugging.
- I will run `flutter analyze` frequently to catch compile-time errors early.
- You can help with runtime testing and provide feedback from backend logs (Express.js/MongoDB) and Postman tests.
- We are developing for an emulator, so the base API URL is `http://10.0.2.2:3000/api`. My IDE is VS Code.
- Backend files are available under `lib/backend_preview` for reference if runtime issues occur.
- If I have any questions, doubts, or confusion, I will let you know.

# Current Issues (Delete once resolved)
- **Analytics Screen (403 Forbidden):** The `/api/analytics` endpoint is returning a 403 Forbidden error. This indicates a backend authorization issue where the authenticated user lacks permissions to access analytics data.
- **Users Screen (403 Forbidden):** The `/api/users` endpoint is returning a 403 Forbidden error. This also indicates a backend authorization issue where the authenticated user lacks permissions to access user data.

# Next Steps
The next logical step is to start implementing the new features and screens based on the updated `openapi-v4.yaml`. This includes creating screens for Analytics, Feedback, Route Optimization, and more.