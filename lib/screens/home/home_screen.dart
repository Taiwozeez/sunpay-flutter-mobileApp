import 'package:flutter/material.dart';
import 'payment_form.dart';
import 'payment_progress_detail.dart';
import 'recent_transactions.dart'; // Import the new component

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key}); // Removed 'const' keyword

  // Sample transactions data
  final List<PaymentHistoryItem> transactions = [
    PaymentHistoryItem(
      id: '1',
      type: 'Top-up',
      date: '2024-01-10T10:30:00',
      amount: '₦5,000',
      keycode: 'ABC123',
      lampNumber: '987654321',
      status: 'Successful',
    ),
    PaymentHistoryItem(
      id: '2',
      type: 'Debit',
      date: '2024-01-09T14:45:00',
      amount: '₦3,500',
      keycode: 'N/A',
      lampNumber: '987654321',
      status: 'Failed',
    ),
    PaymentHistoryItem(
      id: '3',
      type: 'Top-up',
      date: '2024-01-08T09:15:00',
      amount: '₦7,000',
      keycode: 'XYZ789',
      lampNumber: '987654321',
      status: 'Successful',
    ),
    PaymentHistoryItem(
      id: '4',
      type: 'Debit',
      date: '2024-01-07T16:20:00',
      amount: '₦2,800',
      keycode: 'DEF456',
      lampNumber: '987654321',
      status: 'Successful',
    ),
    PaymentHistoryItem(
      id: '5',
      type: 'Top-up',
      date: '2024-01-06T11:10:00',
      amount: '₦6,500',
      keycode: 'GHI789',
      lampNumber: '987654321',
      status: 'Successful',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Sticky Custom Header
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
            child: Row(
              children: [
                // Avatar with 'T'
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00FF00),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text(
                      'T',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Greeting
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hi, Taiwo',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Welcome back!',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),

                // Notification Bell
                IconButton(
                  onPressed: () {
                    // Handle notification
                  },
                  icon: const Icon(Icons.notifications_outlined, size: 24),
                ),
              ],
            ),
          ),

          // Scrollable Main Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Optional: Add a welcome section before the payment form
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Quick Payment',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Make payments for your electricity bills',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // The Payment Form
                  PaymentForm(
                    onPaymentSuccess: (data) {
                      print('Payment successful: $data');
                      // Handle successful payment
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Payment of ₦${data['amount']} submitted!',
                          ),
                          backgroundColor: Colors.green,
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    },
                  ),

                  // Add some spacing
                  const SizedBox(height: 8),

                  // Payment Progress Detail Component
                  PaymentProgressDetail(
                    onMakePayment: () {
                      // Handle make payment action
                      print('Make Payment button pressed');
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Navigating to payment...'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),

                  // Recent Transactions Component
                  RecentTransactions(
                    transactions: transactions,
                    onViewAllPressed: () {
                      // Navigate to history screen
                      print('View All pressed');
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Navigating to transaction history...'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Keeping this method in case you want to use it elsewhere
  Widget _buildCard(String title, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // Handle tap
        },
      ),
    );
  }
}
