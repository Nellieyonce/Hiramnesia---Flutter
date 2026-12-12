# Hiramnesia

**Hiramnesia** is a cross-platform personal asset and lending management application built with Flutter. Designed to eliminate informal tracking errors, it enables individuals to record, monitor, and reconcile borrowed and lent items or funds with structured due-date tracking and persistent local storage.

---

## Key Features

### 1. Authentication & Session Management
* **Account Onboarding:** Dedicated registration and login workflows to isolate user records.
* **Credential Recovery:** Built-in password reset flow for account recovery.
* **Session Control:** Secure sign-out handling from the user profile module.

### 2. Executive Dashboard
* **Real-Time Metrics:** Instant summary cards displaying **Total Borrowed**, **Total Lent**, and **Pending Returns**.
* **Activity Feed:** Chronological preview of recent borrowing and lending transactions.

### 3. Borrowing & Lending Management (CRUD)
* **Transaction Logging:** Create detailed records categorized under **Borrowed** or **Lent**, complete with item descriptions, counterparty details, and target return dates.
* **Record Maintenance:** Full Create, Read, Update, and Delete (CRUD) support for managing active entries.

### 4. Return Tracking & Monitoring
* **Status Lifecycle:** Track items across `Pending` and `Returned` states.
* **Due-Date Monitoring:** Highlight upcoming and overdue obligations for timely follow-up.
* **One-Tap Reconciliation:** Mark active transactions as returned to automatically update dashboard totals and history logs.

### 5. Transaction History & Filtering
* **Audit Log:** Complete archive of historical and settled transactions.
* **Search & Query:** Keyword search across item names and counterparties.
* **Multi-Criteria Filtering:** Filter records by transaction status (`Pending`, `Returned`) or type (`Borrowed`, `Lent`).

### 6. User Profile & Security
* **Account Overview:** View registered profile details and account metadata.
* **Profile Maintenance:** Update personal information and modify account passwords.

---

## Navigation Architecture

The application separates pre-authentication screens (**Login**, **Register**, **Forgot Password**) from the primary workspace. Once authenticated, navigation is anchored by a 5-tab bottom navigation bar:

| Tab | Module | Primary Function |
| :--- | :--- | :--- |
| **Home** | Module 2: Dashboard | Financial/item summary metrics and recent activity |
| **Borrow/Lend** | Module 3: Management | Add, view, edit, and delete borrowing/lending records |
| **Tracking** | Module 4: Return Tracking | Monitor due dates and mark pending items as returned |
| **History** | Module 5: Transaction History | Search and filter past and settled transactions |
| **Profile** | Module 6: User Profile | Manage account details, password updates, and logout |

---

## Database Schema

Hiramnesia uses a relational local database architecture built around two core entities:

### `users`
Stores registered user credentials and profile metadata.
* `id` (Primary Key) — Unique user identifier
* `full_name` — Display name of the account holder
* `email` — Unique email address used for authentication
* `password_hash` — Encrypted user password
* `created_at` — Account creation timestamp

### `transactions`
Stores all borrowing and lending records linked to a specific user.
* `id` (Primary Key) — Unique transaction identifier
* `user_id` (Foreign Key → `users.id`) — Owner of the record
* `type` — Transaction classification (`Borrowed` | `Lent`)
* `item_name` — Description of the item or amount involved
* `person_name` — Counterparty (borrower or lender)
* `transaction_date` — Date the item was borrowed or lent
* `due_date` — Expected return date
* `status` — Current lifecycle state (`Pending` | `Returned`)
* `notes` — Optional remarks or item condition details

---

## Project Structure

```text
cala_hiramnesia/
├── android/            # Android native build configuration
├── ios/                # iOS native build configuration
├── lib/
│   └── main.dart       # Core application entry point, UI screens, and state logic
├── test/               # Widget and unit test suites
├── web/                # Web platform assets and entry point
├── pubspec.yaml        # Project dependencies and asset declarations
└── README.md           # Project documentation