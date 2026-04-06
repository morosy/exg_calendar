# AGENTS.md

## 📌 Project Overview
Project Name: ExGCalendar  
Flutter Project Name: exg_calendar  
App Name: ExG-Calendar  

This project is a Flutter application that creates Google Calendar events based on user-defined rules.

---

## 🎯 Development Principles

- Prioritize **readability and maintainability**
- Avoid unnecessary abstraction
- Prefer **simple and explicit logic**
- Follow Flutter best practices

---

## 🧱 Architecture

- Architecture: MVVM (simple)
- State Management: Riverpod
- UI: Flutter (Material 3)
- API: Google Calendar REST API

---

## 📁 Directory Structure
```
lib/
├ core/ # constants, utils, common
├ features/
│ ├ home/
│ ├ create_event/
│ ├ preview/
│ └ settings/
├ models/
├ services/ # API (Google Calendar)
├ repositories/
└ main.dart
```


---

## 🧑‍💻 Coding Style

### General
- Use **4 spaces indentation**
- Always use `{}` even for single-line blocks
- Use meaningful variable names
- Avoid magic numbers → define constants

---

### Naming Convention

| Type | Rule | Example |
|------|------|--------|
| File | snake_case | home_screen.dart |
| Class | PascalCase | HomeScreen |
| Variable | camelCase | selectedDate |
| Constant | lowerCamelCase | maxEventCount |

---

### Widget Rules

- Prefer **StatelessWidget**
- Use **ConsumerWidget (Riverpod)** when needed
- Split widgets if file > 200 lines

---

### UI Rules

- Use `const` wherever possible
- Avoid deeply nested widgets
- Extract reusable widgets

---

## 🧠 State Management

- Use Riverpod
- Do NOT use setState for global state
- Keep UI and logic separated

---

## 🌐 API Rules

- Wrap all API calls in `services/`
- Do not call API directly from UI
- Handle errors explicitly

---

## 🗓️ Calendar Logic Rules

### Event Creation Modes

1. Native Recurrence (Google)
2. Expanded Events (App-generated)

Use rules:

- If standard recurrence → use Google RRULE
- If custom logic → generate individual events

---

## ⚠️ Error Handling

- Always handle API errors
- Show user-friendly messages
- Log debug info (dev only)

---

## 🧪 Testing (Optional for now)

- Unit tests for logic
- No UI tests required initially

---

## 🚫 Do NOT

- Do not over-engineer
- Do not introduce unnecessary packages
- Do not mix UI and business logic
- Do not hardcode API keys

---

## 📝 Comments

- Comment only when necessary
- Explain "why", not "what"

---

## 🔄 Future Extensibility

- Support template reuse
- Support event editing
- Support sync and deduplication

---

## ✅ Definition of Done

- Code compiles
- No warnings
- UI matches design
- Logic works as expected
