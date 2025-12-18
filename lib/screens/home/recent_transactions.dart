import 'package:flutter/material.dart';

// Transaction data model
class PaymentHistoryItem {
  final String id;
  final String type;
  final String date;
  final String amount;
  final String keycode;
  final String lampNumber;
  final String status;

  PaymentHistoryItem({
    required this.id,
    required this.type,
    required this.date,
    required this.amount,
    required this.keycode,
    required this.lampNumber,
    required this.status,
  });
}

class RecentTransactions extends StatelessWidget {
  final List<PaymentHistoryItem> transactions;
  final VoidCallback? onViewAllPressed;

  const RecentTransactions({
    super.key,
    required this.transactions,
    this.onViewAllPressed,
  });

  // Define colors (you can move these to a constants file)
  static const Color primaryColor = Color(0xFFFFD700);
  static const Color topupColor = Color(0xFF10B981);
  static const Color debitColor = Color(0xFFEF4444);
  static const Color successColor = Color(0xFF10B981);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color textColor = Color(0xFF000000);
  static const Color textSecondaryColor = Color(0xFF666666);

  String getTimeAgo(String dateString) {
    final date = DateTime.parse(dateString);
    final now = DateTime.now();
    final diffInHours = now.difference(date).inHours;

    if (diffInHours < 1) {
      final diffInMinutes = now.difference(date).inMinutes;
      return '${diffInMinutes} min ago';
    } else if (diffInHours < 24) {
      return '${diffInHours} hour${diffInHours > 1 ? 's' : ''} ago';
    } else {
      final diffInDays = diffInHours ~/ 24;
      return '${diffInDays} day${diffInDays > 1 ? 's' : ''} ago';
    }
  }

  Color getTypeColor(String type) {
    return type == 'Top-up' ? topupColor : debitColor;
  }

  Color getStatusColor(String status) {
    return status == 'Successful' ? successColor : errorColor;
  }

  @override
  Widget build(BuildContext context) {
    // Sample transactions data (you can remove this when you pass real data)
    final recentTransactions = transactions.take(4).toList();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      color: Colors.white,
      child: Column(
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Transactions',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontFamily: 'Poppins',
                ),
              ),
              GestureDetector(
                onTap: onViewAllPressed,
                child: Text(
                  'View All',
                  style: TextStyle(
                    color: primaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Transactions List
          ...recentTransactions.map((item) {
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Transaction Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item.type,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: getTypeColor(item.type),
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              Text(
                                getTimeAgo(item.date),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF666666),
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item.keycode != 'N/A' ? 'Keycode available' : 'Payment failed',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF666666),
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'LN: ${item.lampNumber}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF666666),
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Transaction Amount
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${item.type == 'Top-up' ? '+' : '-'}${item.amount}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: item.type == 'Top-up' ? topupColor : textColor,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.status,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: getStatusColor(item.status),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                if (item.id != recentTransactions.last.id)
                  Container(
                    height: 1,
                    color: const Color(0xFFF0F0F0),
                    margin: const EdgeInsets.symmetric(vertical: 12),
                  ),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }
}