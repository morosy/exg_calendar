---

name: flutter-ui
description: >
Use this skill when designing or implementing Flutter UI.
Especially for screen layout, widgets, and clean UI architecture.
-----------------------------------------------------------------

# Flutter UI Skill

## 🎯 Purpose

Design and implement clean, maintainable Flutter UI based on given specifications.

---

## 🧱 Core Principles

* Keep UI simple and readable
* Avoid deeply nested widgets
* Use StatelessWidget whenever possible
* Split widgets when they become large (>200 lines)

---

## 🧩 Layout Rules

### Basic Mapping

| Concept           | Flutter  |
| ----------------- | -------- |
| Vertical layout   | Column   |
| Horizontal layout | Row      |
| Spacing           | SizedBox |
| Padding           | Padding  |
| Fill              | Expanded |

---

## 📐 Screen Structure Pattern

```dart
Scaffold(
    appBar: AppBar(),
    body: Column(
        children: [
            Header(),
            Expanded(child: Content()),
        ],
    ),
    floatingActionButton: FloatingActionButton(),
)
```

---

## 📱 Home Screen (ExG-Calendar)

### Requirements

* Monthly calendar
* Header with year/month
* FloatingActionButton for adding events

### Structure

```dart
Column(
    children: [
        CalendarHeader(),
        Expanded(child: CalendarGrid()),
    ],
)
```

---

## 📦 Widget Design Rules

* Extract reusable widgets
* Use const constructors
* Avoid inline logic in UI

---

## 🎨 Styling

* Minimal design
* One accent color
* Avoid overuse of colors

---

## ⚠️ Anti-patterns

* Deep nesting
* Mixing business logic in UI
* Overusing setState

---

## 🧪 Output Expectation

* Provide full widget code
* Ensure compile-ready
* Follow Flutter best practices
