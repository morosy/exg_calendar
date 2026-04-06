---

name: google-calendar-api
description: >
Use this skill when interacting with Google Calendar API,
including authentication, event creation, and recurrence handling.
------------------------------------------------------------------

# Google Calendar API Skill

## 🎯 Purpose

Handle all interactions with Google Calendar API safely and correctly.

---

## 🔐 Authentication

* Use OAuth 2.0
* Do not hardcode credentials
* Handle token refresh

---

## 📅 Event Creation

### Required Fields

* summary (title)
* start
* end

### Optional Fields

* location
* description
* colorId

---

## 🧾 Example Payload

```json
{
  "summary": "Event Title",
  "location": "Tokyo",
  "description": "Description",
  "start": {
    "dateTime": "2026-04-01T10:00:00+09:00"
  },
  "end": {
    "dateTime": "2026-04-01T11:00:00+09:00"
  },
  "colorId": "5"
}
```

---

## 🔁 Recurrence

Use RRULE for standard recurrence:

```
RRULE:FREQ=WEEKLY;INTERVAL=1
```

---

## 🧠 Rules

* Standard recurrence → use RRULE
* Custom recurrence → generate multiple events

---

## ⚠️ Error Handling

* Always check API response
* Retry on failure if safe
* Log errors for debugging

---

## 🚫 Do NOT

* Do not call API from UI
* Do not ignore errors
* Do not exceed API limits

---

## 🧪 Output Expectation

* Provide service class
* Include async/await handling
* Separate API logic from UI
