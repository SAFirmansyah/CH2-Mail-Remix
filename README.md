# MailAppRemix 💌

> A playful SwiftUI remix of the Mail app, built as a lightweight prototype for browsing inbox priorities, reading messages, composing new mail, and sliding through mailbox sections with a custom sidebar.

**It is not trying to be a full email client. It is trying to feel like one.**

---

## 📖 Overview

MailAppRemix is an iOS-style mail interface created with SwiftUI. The app focuses on a clean inbox experience where messages are grouped by urgency using reply deadlines like Today, Tomorrow, and up to 5 Days. 

Instead of drowning in endless messages, this prototype highlights what needs attention first.

---

## ✨ Features

* **Familiar Layout:** Inbox screen with a clean, mail-inspired design.
* **Urgency Filters:** Horizontal category filters based on reply deadlines.
* **Dynamic Data Model:** Mail model with computed properties like initials, formatted receive dates, and time-to-reply.
* **Read State:** Mail detail flow that dynamically marks a message as read upon opening.
* **Custom Sidebar:** Slide-in sidebar navigation with multiple mailbox sections.
* **Compose Flow:** Screen for drafting and sending a new message.
* **Sent Mailbox:** View that displays messages created in-app during the current session.
* **Developer Friendly:** SwiftUI previews included for rapid UI iteration.

---

## 🔄 App Flow

### Inbox
The main screen opens into an Inbox view showing incoming messages. Users can browse mail cards, filter messages by urgency, open a message detail page, access the sidebar, or start composing a new message.

### Categories
Messages are grouped into priority buckets:
* Today
* Tomorrow
* 2 Days
* 3 Days
* Later (if it's more than 3 days)

*This makes the app feel more like a priority assistant than a traditional inbox.*

### Sidebar
The custom slide-in sidebar includes destinations for **Inbox**, **Flagged**, **VIP**, **Sent**, **Scheduled**, **Drafts**, and **Trash**. *(Note: At the moment, Sent is the primary functional destination, while some other sections are intentionally placeholder/gimmick buttons).*

### Compose
The New Message screen includes fields for the recipient, Cc/Bcc, subject, reply-by date, and message body. Sending a message appends it to the local `sentMail` list and dismisses the view.

### Sent
The Sent screen displays messages created from the compose flow inside the active app session.

---

## 🛠 Tech Stack

* **Language:** Swift
* **Framework:** SwiftUI
* **IDE:** Xcode

---

## 📁 Key Files

* `FirstScreenView.swift`: Main inbox interface and navigation entry point.
* `Mail.swift`: Core mail data model with computed helpers and category logic.
* `TimeCategories.swift`: Horizontal urgency filter UI.
* `Sidebar.swift`: Slide-in modular mailbox navigation.
* `WriteMsg.swift`: Compose message form.
* `SentMsg.swift`: Sent mailbox screen.
* `MailDetail.swift`: Read-state trigger for opened mail.

---

## 🚦 Current Behavior

This project currently works best as a UI/UX prototype. 

**✅ Implemented:**
* Local sample inbox data
* Category-based filtering
* Read state update on open
* Local compose-to-sent flow
* Sidebar navigation

**🚧 Not implemented:**
* Real backend or mail service integration
* Persistent inbox/sent storage
* Actual search behavior
* Attachment handling
* Select mode actions (bulk delete/move)
* Full mailbox functionality for all sidebar destinations

---

## 🎉 Why It’s Fun

Because a mailbox app does not need to feel boring! MailAppRemix adds urgency-based browsing, playful sidebar behavior, a simple compose-and-send loop, and a prototype feel that is easy to extend. It is part productivity tool, part interface experiment.

---

## 📱 Screens at a Glance

> Inbox first. Priorities visible. Compose fast. Sent tracked. 
> **That is the whole vibe.**

---

## 👥 Authors

Built as a collaborative SwiftUI project by the **MailAppRemix team** (Belva, Hans, and Satria).

## 📄 License

This project is intended for learning, experimentation, and UI prototyping.
