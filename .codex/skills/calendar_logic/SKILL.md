---

name: calendar-logic
description: >
Use this skill when implementing recurrence rules,
custom scheduling, and dynamic event generation logic.
------------------------------------------------------

# Calendar Logic Skill

## 🎯 Purpose

Generate calendar events based on user-defined rules.

---

## 📅 Event Generation Modes

### Mode A: Native Recurrence

Use when:

* Standard recurrence
* No custom title

→ Use Google RRULE

---

### Mode B: Expanded Events

Use when:

* Custom title is used
* Every N days is used

→ Generate individual events

---

## 🔁 Supported Rules

### Standard

* Daily
* Weekly
* Biweekly
* Monthly
* Yearly

---

### Extended

* Every N days
* Custom start date
* Custom end date

---

## 🧮 Generation Algorithm

### Every N days

```
date = startDate

while date <= endDate:
    add event
    date += N days
```

---

## 🧾 Custom Title

### Template Example

```
第{count}回 {title}
```

### Variables

* {title}
* {count}
* {week_index}
* {yyyy}
* {MM}
* {dd}
* {E}

---

### Example Output

Input:

* title: ゼミ
* template: 第{count}回 {title}

Output:

* 第1回 ゼミ
* 第2回 ゼミ

---

## ⚠️ Important Rules

* Always calculate before sending to API
* Avoid duplicate generation
* Ensure chronological order

---

## 🧪 Output Expectation

* Provide clear logic
* Include edge cases
* Ensure correctness

