 Mini TaskHub

Mini TaskHub is a **Flutter-based personal task management app** built with **Supabase** as the backend.  
It demonstrates real-world Flutter development including authentication, database integration, state management, and a modern Figma-inspired UI.

---

 Features

-  Authentication – Email & password login using Supabase Auth  
-  Task Management – Add, edit, delete, and complete tasks  
-  Realtime Updates – Live task sync using Supabase Realtime  
-  Modern UI – Card-based dashboard with smooth animations  
-  Theme Toggle – Light & Dark mode support  
-  Secure Data – User-specific tasks via Supabase RLS  

---

 Tech Stack

 Frontend
- Flutter
- Dart
- Provider (State Management)

 Backend
- Supabase
  - Authentication
  - PostgreSQL Database
  - Realtime subscriptions
  - Row Level Security (RLS)

---

 Project Structure

```text
lib/
├── main.dart
├── app/
│   ├── theme.dart
│   └── theme_provider.dart
├── auth/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── auth_gate.dart
│   └── auth_service.dart
├── dashboard/
│   ├── dashboard_screen.dart
│   ├── task_provider.dart
│   ├── task_model.dart
│   └── add_task_bottom_sheet.dart
├── services/
│   └── supabase_service.dart
└── utils/
    └── validators.dart
