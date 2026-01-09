🗂 Mini TaskHub

Mini TaskHub is a Flutter-based personal task management application built using Supabase as the backend.
The project demonstrates real-world application development with authentication, database integration, state management, and a modern UI inspired by Figma designs.

This project was developed as part of a technical assessment to showcase Flutter, Supabase, and clean app architecture.

✨ Key Features
🔐 Authentication

Email & Password authentication using Supabase Auth

Secure sign up and login

Auth-based routing using an AuthGate

📝 Task Management

Create new tasks

Edit existing tasks

Delete tasks (swipe-to-delete)

Mark tasks as completed / pending

Tasks are user-specific (protected via Supabase RLS)

🔄 Realtime Updates

Live task updates using Supabase Realtime

Changes reflect instantly without manual refresh

🎨 UI & UX

Modern, Figma-inspired dashboard layout

Card-based task UI

Bottom sheet for adding and editing tasks

Smooth animations and transitions

Responsive layout (mobile & web)

🌗 Theme Support

Light / Dark theme toggle

App-wide theme management using Provider

🧰 Tech Stack
Frontend

Flutter

Dart

Provider (State Management)

Backend

Supabase

Authentication

PostgreSQL Database

Realtime subscriptions

Row Level Security (RLS)

📂 Project Structure
lib/
│
├── main.dart
│
├── app/
│   ├── theme.dart
│   ├── theme_provider.dart
│
├── auth/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── auth_gate.dart
│   └── auth_service.dart
│
├── dashboard/
│   ├── dashboard_screen.dart
│   ├── task_provider.dart
│   ├── task_model.dart
│   └── add_task_bottom_sheet.dart
│
├── services/
│   └── supabase_service.dart
│
├── utils/
│   └── validators.dart

🗄 Supabase Setup (Required)

Create a project on https://supabase.com

Enable Email/Password Authentication

Create a tasks table with:

id

title

is_completed

user_id

created_at

Enable Row Level Security (RLS) and add policy:

auth.uid() = user_id

▶️ Running the Project
flutter pub get
flutter run
