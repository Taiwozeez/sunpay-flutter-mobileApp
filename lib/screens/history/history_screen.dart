import 'package:flutter/material.dart';
import 'dart:math';

enum PaymentMethod { debitCard, ussd, sunpay }
enum TransactionStatus { successful, failed }

class Transaction {
  final String id;
  final DateTime date;
  final double amount;
  final PaymentMethod method;
  final String lampNo;
  final String keycode;
  final TransactionStatus status;

  Transaction({
    required this.id,
    required this.date,
    required this.amount,
    required this.method,
    required this.lampNo,
    required this.keycode,
    required this.status,
  });

  String get formattedDate {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }
  
  String get formattedAmount => '₦${amount.toInt().toString()}';
  String get methodString => method.toString().split('.').last.replaceAll('Card', ' card');
  String get statusString => status.toString().split('.').last;
  bool get isSuccessful => status == TransactionStatus.successful;
}

// Helper functions
String generateKeycode() {
  final random = Random();
  final digits = List.generate(15, (_) => random.nextInt(10)).join();
  return '${digits.substring(0, 3)}-${digits.substring(3, 6)}-${digits.substring(6, 9)}-${digits.substring(9, 12)}-${digits.substring(12, 15)}';
}

PaymentMethod getRandomMethod() {
  final random = Random();
  final methods = [PaymentMethod.debitCard, PaymentMethod.ussd, PaymentMethod.sunpay];
  return methods[random.nextInt(methods.length)];
}

final List<Transaction> allTransactions = [
  Transaction(
    id: "TXN001",
    date: DateTime(2025, 11, 1),
    amount: 2000,
    method: getRandomMethod(),
    lampNo: "LX: 4872859",
    keycode: generateKeycode(),
    status: TransactionStatus.successful,
  ),
  Transaction(
    id: "TXN002",
    date: DateTime(2025, 11, 2),
    amount: 3500,
    method: getRandomMethod(),
    lampNo: "LX: 80216847",
    keycode: "N/A",
    status: TransactionStatus.failed,
  ),
  Transaction(
    id: "TXN003",
    date: DateTime(2025, 11, 3),
    amount: 1200,
    method: getRandomMethod(),
    lampNo: "LX: 61497125",
    keycode: generateKeycode(),
    status: TransactionStatus.successful,
  ),
  Transaction(
    id: "TXN004",
    date: DateTime(2025, 11, 4),
    amount: 5000,
    method: getRandomMethod(),
    lampNo: "LX: 21547860",
    keycode: generateKeycode(),
    status: TransactionStatus.successful,
  ),
  Transaction(
    id: "TXN005",
    date: DateTime(2025, 11, 5),
    amount: 1800,
    method: getRandomMethod(),
    lampNo: "LX: 78012548",
    keycode: "N/A",
    status: TransactionStatus.failed,
  ),
  Transaction(
    id: "TXN006",
    date: DateTime(2025, 11, 6),
    amount: 7000,
    method: getRandomMethod(),
    lampNo: "LX: 34692378",
    keycode: generateKeycode(),
    status: TransactionStatus.successful,
  ),
  Transaction(
    id: "TXN007",
    date: DateTime(2025, 11, 7),
    amount: 2750,
    method: getRandomMethod(),
    lampNo: "LX: 56781234",
    keycode: generateKeycode(),
    status: TransactionStatus.successful,
  ),
  Transaction(
    id: "TXN008",
    date: DateTime(2025, 11, 8),
    amount: 3100,
    method: getRandomMethod(),
    lampNo: "LX: 91254578",
    keycode: "N/A",
    status: TransactionStatus.failed,
  ),
  Transaction(
    id: "TXN009",
    date: DateTime(2025, 11, 15),
    amount: 4200,
    method: getRandomMethod(),
    lampNo: "LX: 12345678",
    keycode: generateKeycode(),
    status: TransactionStatus.successful,
  ),
  Transaction(
    id: "TXN010",
    date: DateTime(2025, 11, 20),
    amount: 6500,
    method: getRandomMethod(),
    lampNo: "LX: 87654321",
    keycode: generateKeycode(),
    status: TransactionStatus.successful,
  ),
];

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  DateTime? fromDate;
  DateTime? toDate;
  List<Transaction> filteredTransactions = allTransactions;
  int currentPage = 1;
  Transaction? selectedTransaction;
  bool isModalOpen = false;
  final ScrollController _scrollController = ScrollController();

  int get itemsPerPage => 5;
  int get totalPages => (filteredTransactions.length / itemsPerPage).ceil();
  int get startIndex => (currentPage - 1) * itemsPerPage;
  List<Transaction> get paginatedTransactions => filteredTransactions.sublist(
        startIndex,
        startIndex + itemsPerPage > filteredTransactions.length
            ? filteredTransactions.length
            : startIndex + itemsPerPage,
      );

  void handleApplyFilter() {
    if (fromDate == null && toDate == null) {
      setState(() {
        filteredTransactions = allTransactions;
        currentPage = 1;
      });
      return;
    }

    final filtered = allTransactions.where((txn) {
      if (fromDate != null && toDate != null) {
        return txn.date.isAfter(fromDate!.subtract(const Duration(days: 1))) &&
            txn.date.isBefore(toDate!.add(const Duration(days: 1)));
      } else if (fromDate != null) {
        return txn.date.isAfter(fromDate!.subtract(const Duration(days: 1)));
      } else if (toDate != null) {
        return txn.date.isBefore(toDate!.add(const Duration(days: 1)));
      }
      return true;
    }).toList();

    setState(() {
      filteredTransactions = filtered;
      currentPage = 1;
    });
  }

  void handleClearFilter() {
    setState(() {
      fromDate = null;
      toDate = null;
      filteredTransactions = allTransactions;
      currentPage = 1;
    });
  }

  void handleDownloadStatement() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Statement download feature coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void handleViewReceipt(Transaction transaction) {
    setState(() {
      selectedTransaction = transaction;
      isModalOpen = true;
    });
  }

  Widget _buildMethodIcon(PaymentMethod method) {
    switch (method) {
      case PaymentMethod.debitCard:
        return const Icon(Icons.credit_card, size: 16, color: Color(0xFF64748B));
      case PaymentMethod.ussd:
        return const Icon(Icons.phone, size: 16, color: Color(0xFF64748B));
      case PaymentMethod.sunpay:
        return const Icon(Icons.currency_exchange, size: 16, color: Color(0xFF64748B));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Stack(
        children: [
          // Content
          Column(
            children: [
              // Sticky Header
              Container(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 16,
                  left: 16,
                  right: 16,
                  bottom: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      offset: const Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Payment History',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'View and manage your payment records',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: handleDownloadStatement,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.download, size: 20, color: Colors.black),
                            SizedBox(width: 8),
                            Text(
                              'Download Statement',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Scrollable Content
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Date Filters
                        _buildDateFilters(),
                        const SizedBox(height: 24),
                        
                        // Table
                        _buildMobileTable(),
                        const SizedBox(height: 24),
                        
                        // Pagination
                        _buildPagination(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // Receipt Modal
          if (isModalOpen && selectedTransaction != null)
            _buildReceiptModal(),
        ],
      ),
    );
  }

  Widget _buildDateFilters() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildDateField('From Date', fromDate, (date) {
            setState(() => fromDate = date);
          }),
          const SizedBox(height: 16),
          _buildDateField('To Date', toDate, (date) {
            setState(() => toDate = date);
          }),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: handleApplyFilter,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Apply',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: handleClearFilter,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  child: const Text(
                    'Clear',
                    style: TextStyle(
                      color: Color(0xFF1E293B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateField(String label, DateTime? date, Function(DateTime?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final selected = await showDatePicker(
              context: context,
              initialDate: date ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
            );
            if (selected != null) {
              onChanged(selected);
            }
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
            ),
            child: Row(
              children: [
                const Icon(Icons.calendar_today, size: 20, color: Color(0xFF64748B)),
                const SizedBox(width: 12),
                Text(
                  date != null
                      ? '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}'
                      : 'Select date',
                  style: TextStyle(
                    color: date != null ? const Color(0xFF1E293B) : const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileTable() {
    return Column(
      children: paginatedTransactions.map((transaction) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0), width: 2),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transaction.formattedDate,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        Text(
                          transaction.formattedAmount,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: transaction.isSuccessful
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      transaction.statusString,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: transaction.isSuccessful
                            ? const Color(0xFF16A34A)
                            : const Color(0xFFDC2626),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildMobileTableRow('Payment Method', Row(
                children: [
                  _buildMethodIcon(transaction.method),
                  const SizedBox(width: 8),
                  Text(
                    transaction.methodString,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF3B82F6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              )),
              const SizedBox(height: 8),
              _buildMobileTableRow('Lamp No.', Text(
                transaction.lampNo,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF3B82F6),
                  fontWeight: FontWeight.w500,
                ),
              )),
              const SizedBox(height: 8),
              _buildMobileTableRow('Keycode', Text(
                transaction.keycode,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF0891B2),
                  fontFamily: 'Courier',
                ),
              )),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => handleViewReceipt(transaction),
                  icon: const Icon(Icons.remove_red_eye, size: 20, color: Color(0xFF3B82F6)),
                  label: const Text(
                    'View Receipt',
                    style: TextStyle(
                      color: Color(0xFF3B82F6),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMobileTableRow(String label, Widget value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: value,
        ),
      ],
    );
  }

  Widget _buildPagination() {
    return Column(
      children: [
        Text(
          'Showing ${startIndex + 1}-${startIndex + paginatedTransactions.length} of ${filteredTransactions.length} transactions',
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: currentPage > 1
                  ? () => setState(() => currentPage--)
                  : null,
              icon: const Icon(Icons.chevron_left, color: Color(0xFF1E293B)),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                disabledBackgroundColor: Colors.grey.shade200,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              'Page $currentPage of $totalPages',
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(width: 16),
            IconButton(
              onPressed: currentPage < totalPages
                  ? () => setState(() => currentPage++)
                  : null,
              icon: const Icon(Icons.chevron_right, color: Colors.black),
              style: IconButton.styleFrom(
                backgroundColor: Colors.yellow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                disabledBackgroundColor: Colors.grey.shade200,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReceiptModal() {
    if (selectedTransaction == null) return const SizedBox.shrink();

    return Positioned.fill(
      child: GestureDetector(
        onTap: () => setState(() => isModalOpen = false),
        child: Container(
          color: Colors.black54,
          child: Center(
            child: GestureDetector(
              onTap: () {}, // Prevent closing when tapping inside
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Payment Receipt',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                        IconButton(
                          onPressed: () => setState(() => isModalOpen = false),
                          icon: const Icon(Icons.close, color: Color(0xFF64748B)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildReceiptRow('Transaction ID:', selectedTransaction!.id),
                    _buildReceiptRow('Date:', selectedTransaction!.formattedDate),
                    _buildReceiptRow('Amount:', selectedTransaction!.formattedAmount),
                    _buildReceiptRow('Payment Method:', selectedTransaction!.methodString),
                    _buildReceiptRow('Lamp No.:', selectedTransaction!.lampNo),
                    _buildReceiptRow('Keycode:', selectedTransaction!.keycode),
                    _buildReceiptRow('Status:', selectedTransaction!.statusString,
                      isSuccess: selectedTransaction!.isSuccessful),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() => isModalOpen = false);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Receipt download feature coming soon!'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Download Receipt',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReceiptRow(String label, String value, {bool isSuccess = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isSuccess
                    ? (selectedTransaction!.isSuccessful
                        ? const Color(0xFF16A34A)
                        : const Color(0xFFDC2626))
                    : const Color(0xFF1E293B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}