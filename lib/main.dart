import 'package:flutter/material.dart';

void main() {
  runApp(const HiramHubApp());
}

// ==========================================
// DATA MODELS (Simulating SQLite Tables)
// ==========================================
class UserModel {
  int userId;
  String fullName;
  String email;

  UserModel({
    required this.userId,
    required this.fullName,
    required this.email,
  });

  String get initials {
    final parts = fullName.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return fullName.isNotEmpty ? fullName[0].toUpperCase() : 'U';
  }
}

class TransactionModel {
  int transactionId;
  String type; // 'BORROWED' or 'LENT'
  String itemName;
  String personName;
  double amount;
  String dateBorrowed;
  String dueDate;
  String status; // 'PENDING' or 'RETURNED'

  TransactionModel({
    required this.transactionId,
    required this.type,
    required this.itemName,
    required this.personName,
    required this.amount,
    required this.dateBorrowed,
    required this.dueDate,
    required this.status,
  });
}

// ==========================================
// ROOT APPLICATION & DESIGN TOKENS
// ==========================================
class HiramHubApp extends StatelessWidget {
  const HiramHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HiramHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
          primary: const Color(0xFF7C3AED),
          surface: const Color(0xFFF8FAFC),
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        fontFamily: 'Roboto',
      ),
      home: const AuthWrapper(),
    );
  }
}

// ==========================================
// MODULE 1: AUTHENTICATION (Login / Register / Forgot)
// ==========================================
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  String _authMode = 'login';
  final UserModel _currentUser = UserModel(
    userId: 1,
    fullName: 'Juan Dela Cruz',
    email: 'juan.delacruz@email.com',
  );

  final _emailCtrl = TextEditingController(text: 'juan.delacruz@email.com');
  final _passCtrl = TextEditingController(text: 'password123');
  final _nameCtrl = TextEditingController();

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFF1E293B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _goToDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MainNavigationShell(user: _currentUser),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF5F3FF), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: _authMode == 'login'
                  ? _buildLogin()
                  : _authMode == 'register'
                      ? _buildRegister()
                      : _buildForgot(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoHeader(String title, String subtitle) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7C3AED).withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(Icons.handshake_rounded, color: Colors.white, size: 36),
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
        ),
      ],
    );
  }

  Widget _buildLogin() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildLogoHeader(
          'Welcome to HiramHub',
          'Smart borrowing & lending tracker for students',
        ),
        const SizedBox(height: 28),
        TextField(
          controller: _emailCtrl,
          decoration: _inputDeco('Email Address', Icons.email_outlined),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _passCtrl,
          obscureText: true,
          decoration: _inputDeco('Password', Icons.lock_outline),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => setState(() => _authMode = 'forgot'),
            child: const Text(
              'Forgot Password?',
              style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF7C3AED)),
            ),
          ),
        ),
        const SizedBox(height: 8),
        _primaryButton('Sign In to Account', () {
          _showSnack('Welcome back, ${_currentUser.fullName}!');
          _goToDashboard();
        }),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  _showSnack('Signed in with Google');
                  _goToDashboard();
                },
                icon: const Icon(Icons.g_mobiledata, color: Colors.red, size: 24),
                label: const Text('Google', style: TextStyle(color: Color(0xFF334155))),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {
                  _showSnack('Signed in with Apple');
                  _goToDashboard();
                },
                icon: const Icon(Icons.apple, color: Colors.black, size: 20),
                label: const Text('Apple', style: TextStyle(color: Color(0xFF334155))),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Don't have an account? ", style: TextStyle(color: Color(0xFF64748B))),
            GestureDetector(
              onTap: () => setState(() => _authMode = 'register'),
              child: const Text(
                'Register Now',
                style: TextStyle(color: Color(0xFF7C3AED), fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRegister() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            onPressed: () => setState(() => _authMode = 'login'),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
        ),
        _buildLogoHeader(
          'Create Account',
          'Join HiramHub to organize your borrowed & lent records.',
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _nameCtrl,
          decoration: _inputDeco('Full Name (e.g. Juan Dela Cruz)', Icons.person_outline),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _emailCtrl,
          decoration: _inputDeco('Email Address', Icons.email_outlined),
        ),
        const SizedBox(height: 12),
        TextField(
          obscureText: true,
          decoration: _inputDeco('Password', Icons.lock_outline),
        ),
        const SizedBox(height: 20),
        _primaryButton('Create HiramHub Account', () {
          if (_nameCtrl.text.trim().isNotEmpty) {
            _currentUser.fullName = _nameCtrl.text.trim();
          }
          _currentUser.email = _emailCtrl.text.trim();
          _showSnack('Account created! Logging in...');
          _goToDashboard();
        }),
      ],
    );
  }

  Widget _buildForgot() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: IconButton(
            onPressed: () => setState(() => _authMode = 'login'),
            icon: const Icon(Icons.arrow_back_rounded),
          ),
        ),
        _buildLogoHeader(
          'Reset Password',
          'Enter your registered email to receive a recovery link.',
        ),
        const SizedBox(height: 24),
        TextField(
          controller: _emailCtrl,
          decoration: _inputDeco('Registered Email', Icons.email_outlined),
        ),
        const SizedBox(height: 20),
        _primaryButton('Send Recovery Link', () {
          _showSnack('Recovery link sent to ${_emailCtrl.text}');
          setState(() => _authMode = 'login');
        }),
      ],
    );
  }

  InputDecoration _inputDeco(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20, color: const Color(0xFF94A3B8)),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
    );
  }

  Widget _primaryButton(String text, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7C3AED).withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(
          text,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
    );
  }
}

// ==========================================
// MAIN BOTTOM NAVIGATION SHELL (MODULES 2 - 6)
// ==========================================
class MainNavigationShell extends StatefulWidget {
  final UserModel user;
  const MainNavigationShell({super.key, required this.user});

  @override
  State<MainNavigationShell> createState() => _MainNavigationShellState();
}

class _MainNavigationShellState extends State<MainNavigationShell> {
  int _selectedIndex = 0;

  final List<TransactionModel> _transactions = [
    TransactionModel(
      transactionId: 101,
      type: 'LENT',
      itemName: 'Scientific Calculator (Casio)',
      personName: 'Maria Clara',
      amount: 0,
      dateBorrowed: '2026-12-08',
      dueDate: '2026-12-14',
      status: 'PENDING',
    ),
    TransactionModel(
      transactionId: 102,
      type: 'BORROWED',
      itemName: '₱750.00 Project Fund',
      personName: 'Pedro Penduko',
      amount: 750,
      dateBorrowed: '2026-12-10',
      dueDate: '2026-12-18',
      status: 'PENDING',
    ),
    TransactionModel(
      transactionId: 103,
      type: 'LENT',
      itemName: '₱3,200.00 Event Ticket',
      personName: 'Andres Bonifacio',
      amount: 3200,
      dateBorrowed: '2026-12-05',
      dueDate: '2026-12-20',
      status: 'PENDING',
    ),
    TransactionModel(
      transactionId: 104,
      type: 'BORROWED',
      itemName: 'Type-C Fast Charger',
      personName: 'Liza Soberano',
      amount: 0,
      dateBorrowed: '2026-12-01',
      dueDate: '2026-12-11',
      status: 'RETURNED',
    ),
  ];

  void _showToast(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF0F172A),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openAddOrEditModal({TransactionModel? existing}) {
    String selectedType = existing?.type ?? 'BORROWED';
    final itemCtrl = TextEditingController(text: existing?.itemName ?? '');
    final personCtrl = TextEditingController(text: existing?.personName ?? '');
    final amountCtrl = TextEditingController(
        text: existing != null ? existing.amount.toStringAsFixed(0) : '0');
    final dueCtrl = TextEditingController(text: existing?.dueDate ?? '2026-12-22');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    existing == null ? 'Add New Transaction' : 'Edit Transaction',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ChoiceChip(
                          label: const Center(child: Text('BORROWED')),
                          selected: selectedType == 'BORROWED',
                          selectedColor: const Color(0xFFF59E0B),
                          labelStyle: TextStyle(
                            color: selectedType == 'BORROWED' ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                          onSelected: (_) => setModalState(() => selectedType = 'BORROWED'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ChoiceChip(
                          label: const Center(child: Text('LENT')),
                          selected: selectedType == 'LENT',
                          selectedColor: const Color(0xFF10B981),
                          labelStyle: TextStyle(
                            color: selectedType == 'LENT' ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                          ),
                          onSelected: (_) => setModalState(() => selectedType = 'LENT'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: itemCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Item Name or Cash Description',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: personCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Person Involved (Borrower / Lender)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: amountCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Amount (₱)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: dueCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Due Date (YYYY-MM-DD)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (itemCtrl.text.trim().isEmpty || personCtrl.text.trim().isEmpty) {
                        return;
                      }
                      setState(() {
                        if (existing != null) {
                          existing.type = selectedType;
                          existing.itemName = itemCtrl.text.trim();
                          existing.personName = personCtrl.text.trim();
                          existing.amount = double.tryParse(amountCtrl.text) ?? 0;
                          existing.dueDate = dueCtrl.text.trim();
                          _showToast('Record updated!');
                        } else {
                          _transactions.insert(
                            0,
                            TransactionModel(
                              transactionId: DateTime.now().millisecondsSinceEpoch,
                              type: selectedType,
                              itemName: itemCtrl.text.trim(),
                              personName: personCtrl.text.trim(),
                              amount: double.tryParse(amountCtrl.text) ?? 0,
                              dateBorrowed: '2026-12-12',
                              dueDate: dueCtrl.text.trim(),
                              status: 'PENDING',
                            ),
                          );
                          _showToast('New record added!');
                        }
                      });
                      Navigator.pop(ctx);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7C3AED),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text('Save Record', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(
        user: widget.user,
        transactions: _transactions,
        onQuickAdd: () => _openAddOrEditModal(),
        onGoTracking: () => setState(() => _selectedIndex = 2),
        onGoHistory: () => setState(() => _selectedIndex = 3),
        onGoProfile: () => setState(() => _selectedIndex = 4),
      ),
      BorrowLendScreen(
        transactions: _transactions,
        onAdd: () => _openAddOrEditModal(),
        onEdit: (tx) => _openAddOrEditModal(existing: tx),
        onDelete: (id) {
          setState(() {
            _transactions.removeWhere((t) => t.transactionId == id);
          });
          _showToast('Record deleted');
        },
      ),
      ReturnTrackingScreen(
        transactions: _transactions,
        onMarkReturned: (tx) {
          setState(() {
            tx.status = 'RETURNED';
          });
          _showToast('Marked as Returned!');
        },
      ),
      HistoryScreen(transactions: _transactions),
      ProfileScreen(
        user: widget.user,
        transactions: _transactions,
        onUpdateUser: (name, email) {
          setState(() {
            widget.user.fullName = name;
            widget.user.email = email;
          });
          _showToast('Profile updated!');
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(child: screens[_selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFEDE9FE),
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: Color(0xFF7C3AED)),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.swap_horiz_rounded),
            selectedIcon: Icon(Icons.swap_horiz_rounded, color: Color(0xFF7C3AED)),
            label: 'Borrow/Lend',
          ),
          NavigationDestination(
            icon: Icon(Icons.access_time_outlined),
            selectedIcon: Icon(Icons.access_time_filled, color: Color(0xFF7C3AED)),
            label: 'Tracking',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded, color: Color(0xFF7C3AED)),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded, color: Color(0xFF7C3AED)),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ==========================================
// MODULE 2: DASHBOARD SCREEN
// ==========================================
class DashboardScreen extends StatelessWidget {
  final UserModel user;
  final List<TransactionModel> transactions;
  final VoidCallback onQuickAdd;
  final VoidCallback onGoTracking;
  final VoidCallback onGoHistory;
  final VoidCallback onGoProfile;

  const DashboardScreen({
    super.key,
    required this.user,
    required this.transactions,
    required this.onQuickAdd,
    required this.onGoTracking,
    required this.onGoHistory,
    required this.onGoProfile,
  });

  @override
  Widget build(BuildContext context) {
    final totalLent = transactions
        .where((t) => t.type == 'LENT' && t.status == 'PENDING')
        .fold(0.0, (sum, t) => sum + t.amount);
    final totalBorrowed = transactions
        .where((t) => t.type == 'BORROWED' && t.status == 'PENDING')
        .fold(0.0, (sum, t) => sum + t.amount);
    final pendingCount = transactions.where((t) => t.status == 'PENDING').length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Magandang araw 👋', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                Text(user.fullName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              ],
            ),
            GestureDetector(
              onTap: onGoProfile,
              child: CircleAvatar(
                backgroundColor: const Color(0xFF7C3AED),
                child: Text(user.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7C3AED).withValues(alpha: 0.35),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('ACTIVE CASH FLOW', style: TextStyle(color: Color(0xFFDDD6FE), fontSize: 11, fontWeight: FontWeight.bold)),
                      Text(
                        '₱ ${(totalLent - totalBorrowed).toStringAsFixed(0)}',
                        style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: onQuickAdd,
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Quick Add'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _statBox('Total Lent', '₱ ${totalLent.toStringAsFixed(0)}', const Color(0xFF6EE7B7)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _statBox('Total Borrowed', '₱ ${totalBorrowed.toStringAsFixed(0)}', const Color(0xFFFCD34D)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: onGoTracking,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              border: Border.all(color: const Color(0xFFFDE68A)),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFF59E0B), borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.hourglass_bottom_rounded, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$pendingCount Pending Returns', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF78350F))),
                      const Text('Tap to monitor due dates & mark returned', style: TextStyle(fontSize: 11, color: Color(0xFFB45309))),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Color(0xFFD97706)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('RECENT TRANSACTIONS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Color(0xFF475569))),
            TextButton(onPressed: onGoHistory, child: const Text('See All')),
          ],
        ),
        ...transactions.take(4).map((tx) => _txCard(tx)),
      ],
    );
  }

  Widget _statBox(String label, String value, Color accent) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: accent, fontSize: 11, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }

  Widget _txCard(TransactionModel tx) {
    final isLent = tx.type == 'LENT';
    final isReturned = tx.status == 'RETURNED';
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFEDE9FE)),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isLent ? const Color(0xFFECFDF5) : const Color(0xFFFFFBEB),
          child: Icon(
            isLent ? Icons.volunteer_activism : Icons.payments_outlined,
            color: isLent ? const Color(0xFF10B981) : const Color(0xFFF59E0B),
            size: 20,
          ),
        ),
        title: Text(tx.itemName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        subtitle: Text('${isLent ? "Lent to" : "From"} ${tx.personName}', style: const TextStyle(fontSize: 11)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isReturned ? const Color(0xFFD1FAE5) : const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tx.status,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  color: isReturned ? const Color(0xFF047857) : const Color(0xFFB45309),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text('Due ${tx.dueDate}', style: const TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// MODULE 3: BORROW & LEND CRUD SCREEN
// ==========================================
class BorrowLendScreen extends StatefulWidget {
  final List<TransactionModel> transactions;
  final VoidCallback onAdd;
  final Function(TransactionModel) onEdit;
  final Function(int) onDelete;

  const BorrowLendScreen({
    super.key,
    required this.transactions,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<BorrowLendScreen> createState() => _BorrowLendScreenState();
}

class _BorrowLendScreenState extends State<BorrowLendScreen> {
  String _tab = 'BORROWED';

  @override
  Widget build(BuildContext context) {
    final list = widget.transactions.where((t) => t.type == _tab).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Borrow & Lend', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                  Text('Add, edit, or delete item & cash logs', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                ],
              ),
              ElevatedButton.icon(
                onPressed: widget.onAdd,
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add Record'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7C3AED),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _tabBtn('BORROWED')),
              const SizedBox(width: 10),
              Expanded(child: _tabBtn('LENT')),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: list.isEmpty
                ? const Center(child: Text('No records in this category.'))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, idx) {
                      final tx = list[idx];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                          side: const BorderSide(color: Color(0xFFEDE9FE)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(tx.itemName, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit_rounded, color: Color(0xFF0284C7), size: 20),
                                        onPressed: () => widget.onEdit(tx),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFE11D48), size: 20),
                                        onPressed: () => widget.onDelete(tx.transactionId),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Text('${tx.type == "LENT" ? "Borrower" : "Lender"}: ${tx.personName}',
                                  style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                              const Divider(height: 18),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Due: ${tx.dueDate}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                                  Text(
                                    tx.amount > 0 ? '₱${tx.amount.toStringAsFixed(0)}' : 'Physical Item',
                                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF7C3AED)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _tabBtn(String label) {
    final active = _tab == label;
    final count = widget.transactions.where((t) => t.type == label).length;
    return GestureDetector(
      onTap: () => setState(() => _tab = label),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF7C3AED) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? const Color(0xFF7C3AED) : const Color(0xFFE2E8F0)),
        ),
        child: Center(
          child: Text(
            '$label ($count)',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: active ? Colors.white : const Color(0xFF475569),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// MODULE 4: RETURN TRACKING SCREEN
// ==========================================
class ReturnTrackingScreen extends StatefulWidget {
  final List<TransactionModel> transactions;
  final Function(TransactionModel) onMarkReturned;

  const ReturnTrackingScreen({
    super.key,
    required this.transactions,
    required this.onMarkReturned,
  });

  @override
  State<ReturnTrackingScreen> createState() => _ReturnTrackingScreenState();
}

class _ReturnTrackingScreenState extends State<ReturnTrackingScreen> {
  String _statusTab = 'PENDING';

  @override
  Widget build(BuildContext context) {
    final list = widget.transactions.where((t) => t.status == _statusTab).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Return Tracking', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const Text('Monitor deadlines & mark items as returned', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => setState(() => _statusTab = 'PENDING'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _statusTab == 'PENDING' ? const Color(0xFFF59E0B) : Colors.white,
                    foregroundColor: _statusTab == 'PENDING' ? Colors.white : Colors.black87,
                  ),
                  child: Text('Pending (${widget.transactions.where((t) => t.status == 'PENDING').length})'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => setState(() => _statusTab = 'RETURNED'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _statusTab == 'RETURNED' ? const Color(0xFF10B981) : Colors.white,
                    foregroundColor: _statusTab == 'RETURNED' ? Colors.white : Colors.black87,
                  ),
                  child: Text('Returned (${widget.transactions.where((t) => t.status == 'RETURNED').length})'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (_, idx) {
                final tx = list[idx];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(tx.status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: tx.status == 'PENDING' ? const Color(0xFFD97706) : const Color(0xFF059669))),
                            Text('Due: ${tx.dueDate}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFE11D48))),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(tx.itemName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                        Text('${tx.type == "LENT" ? "Lent to" : "Borrowed from"} ${tx.personName}', style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                        const SizedBox(height: 12),
                        if (tx.status == 'PENDING')
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => widget.onMarkReturned(tx),
                              icon: const Icon(Icons.check_circle_outline, size: 18),
                              label: const Text('Mark as Returned'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF10B981),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          )
                        else
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(color: const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(12)),
                            child: const Center(child: Text('Returned & Settled ✓', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF475569)))),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// MODULE 5: TRANSACTION HISTORY SCREEN
// ==========================================
class HistoryScreen extends StatefulWidget {
  final List<TransactionModel> transactions;
  const HistoryScreen({super.key, required this.transactions});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _query = '';
  String _typeFilter = 'ALL';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.transactions.where((tx) {
      final matchesQuery = tx.itemName.toLowerCase().contains(_query.toLowerCase()) ||
          tx.personName.toLowerCase().contains(_query.toLowerCase());
      final matchesType = _typeFilter == 'ALL' || tx.type == _typeFilter;
      return matchesQuery && matchesType;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Transaction History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          TextField(
            onChanged: (val) => setState(() => _query = val),
            decoration: InputDecoration(
              hintText: 'Search item or person...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: ['ALL', 'BORROWED', 'LENT'].map((type) {
              return ChoiceChip(
                label: Text(type),
                selected: _typeFilter == type,
                selectedColor: const Color(0xFF7C3AED),
                labelStyle: TextStyle(
                  color: _typeFilter == type ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
                onSelected: (_) => setState(() => _typeFilter = type),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (_, idx) {
                final tx = filtered[idx];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  color: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: ListTile(
                    title: Text(tx.itemName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    subtitle: Text('${tx.type} • ${tx.personName} • ${tx.dateBorrowed}', style: const TextStyle(fontSize: 11)),
                    trailing: Text(
                      tx.status,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: tx.status == 'RETURNED' ? const Color(0xFF10B981) : const Color(0xFFF59E0B),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// MODULE 6: USER PROFILE SCREEN (LAVENDER CLAY UI)
// ==========================================
class ProfileScreen extends StatefulWidget {
  final UserModel user;
  final List<TransactionModel> transactions;
  final Function(String, String) onUpdateUser;

  const ProfileScreen({
    super.key,
    required this.user,
    required this.transactions,
    required this.onUpdateUser,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.user.fullName);
    _emailCtrl = TextEditingController(text: widget.user.email);
  }

  @override
  Widget build(BuildContext context) {
    final returnedCount = widget.transactions.where((t) => t.status == 'RETURNED').length;
    final pendingCount = widget.transactions.where((t) => t.status == 'PENDING').length;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFEDE9FE), Color(0xFFF5F3FF), Colors.white],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Center(
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)]),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Center(
                child: Text(
                  widget.user.initials,
                  style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(widget.user.fullName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          ),
          Center(
            child: Text(widget.user.email, style: const TextStyle(fontSize: 12, color: Color(0xFF7C3AED))),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _clayStat('${widget.transactions.length}', 'Total Logs', const Color(0xFF7C3AED))),
              const SizedBox(width: 10),
              Expanded(child: _clayStat('$returnedCount', 'Returned', const Color(0xFF10B981))),
              const SizedBox(width: 10),
              Expanded(child: _clayStat('$pendingCount', 'Pending', const Color(0xFFF59E0B))),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F3FF),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFDDD6FE)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('ACCOUNT SETTINGS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF4C1D95))),
                const SizedBox(height: 12),
                TextField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(labelText: 'Full Name', filled: true, fillColor: Colors.white, border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _emailCtrl,
                  decoration: const InputDecoration(labelText: 'Email Address', filled: true, fillColor: Colors.white, border: OutlineInputBorder()),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () => widget.onUpdateUser(_nameCtrl.text.trim(), _emailCtrl.text.trim()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7C3AED),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Save Profile Changes', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const AuthWrapper()),
              );
            },
            icon: const Icon(Icons.logout_rounded),
            label: const Text('Logout Account', style: TextStyle(fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF43F5E),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _clayStat(String val, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFEDE9FE)),
      ),
      child: Column(
        children: [
          Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: color)),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
        ],
      ),
    );
  }
}