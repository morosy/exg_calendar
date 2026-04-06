# PLANS.md

## 📌 Project Overview

ExG-Calendar is a Flutter application that allows users to create Google Calendar events using flexible and extended recurrence rules.

---

## 🎯 Purpose

To enhance Google Calendar event creation by providing:

- Flexible recurrence (e.g., every N days)
- Dynamic event titles (e.g., 第n回)
- Event preview before creation

---

## 🧑‍💼 Target Users

- Students
- Office workers
- Users managing repetitive schedules
- Small teams

---

## 🧩 Core Features

### 1. Calendar View (Home)

- Monthly calendar display
- Highlight current day
- Tap date → create event
- FAB → create event

---

### 2. Event Creation

#### Input Fields

- Title
- Start DateTime
- End DateTime
- All-day toggle
- Location
- Description
- Color (Google colorId)

---

### 3. Recurrence Rules

#### Standard (Google-compatible)

- Daily
- Weekly
- Biweekly
- Monthly
- Yearly
- Weekday selection

#### Extended (App-specific)

- Every N days
- Custom start date
- Custom end date

---

### 4. Custom Title System

#### Template Examples

- 【第{count}回】{title}
- 第{week_index}週 {title}
- {yyyy}/{MM}/{dd} {title}

#### Supported Variables

- {title}
- {count}
- {week_index}
- {yyyy}
- {MM}
- {dd}
- {E}

---

### 5. Event Generation Logic

#### Mode A: Native Recurrence

Use Google Calendar RRULE if:

- Title is static
- Rule is standard

---

#### Mode B: Expanded Events

Use custom generation if:

- Custom title is used
- Every N days is used

---

### 6. Preview Feature

- Show generated events before creation
- Display first few events
- Show total count

---

### 7. Submission

- Select calendar
- Batch create events
- Show success/failure

---

## 🧱 Data Model

### EventTemplate

- id
- title
- location
- description
- colorId
- isAllDay
- startTime
- endTime

---

### RecurrenceRule

- id
- templateId
- ruleType
- interval
- weekdays
- startDate
- endDate
- customTitleTemplate
- useNativeRecurrence

---

### CreationHistory (Future)

- id
- templateId
- createdAt
- generatedCount
- mode

---

## 🔄 Flow

1. User opens app
2. Selects date or presses "+"
3. Inputs event details
4. Sets recurrence rules
5. (Optional) sets custom title
6. Preview generated events
7. Confirm and create

---

## 🧭 Screens

1. Home
2. Create Event
3. Preview
4. Settings (future)

---

## 🎨 UI Design Principles

- Minimal
- Clean
- Focus on usability
- Avoid clutter

---

## ⚙️ Technical Stack

- Flutter
- Riverpod
- Google Calendar API
- OAuth 2.0

---

## ⚠️ Constraints

- Must follow Google API quota limits
- Must handle duplicate prevention (future)
- Must support multiple calendars

---

## 🚀 MVP Scope

### v0.1

- Calendar view
- Basic event creation
- Standard recurrence
- Google Calendar integration

---

### v0.2

- Every N days
- Start/end conditions
- Template saving

---

### v0.3

- Custom title
- Expanded event generation
- Preview screen

---

## 🔮 Future Enhancements

- Skip holidays
- Edit existing rules
- Sync existing events
- Import/export rules
- Shared templates

---

## ✅ Success Criteria

- User can create recurring events easily
- UI is intuitive
- No duplication bugs
- Stable API integration
