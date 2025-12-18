import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Main Support Screen
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Header
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.amber[400],
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.people,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'How Can We Help You?',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Our support team is here to assist you with any questions or issues.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Contact Cards
                ContactCard(
                  icon: Icons.phone,
                  iconColor: Colors.amber[700]!,
                  title: 'Customer Care Hotline',
                  value: '+234 802 772 3084',
                  subtext: 'Mon - Fri, 8AM - 6PM',
                  onTap: () => _showPhoneDialog(context, '+234 802 772 3084'),
                ),
                const SizedBox(height: 16),
                ContactCard(
                  icon: Icons.chat,
                  iconColor: Colors.green[600]!,
                  title: 'WhatsApp Support',
                  value: '+234 802 772 3084',
                  subtext: 'Quick responses, 24/7',
                  onTap: () => _showWhatsAppDialog(context, '+234 802 772 3084'),
                ),

                const SizedBox(height: 24),

                // FAQ Section
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.help_outline, color: Colors.amber[700], size: 20),
                          const SizedBox(width: 8),
                          const Text(
                            'Frequently Asked Questions',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ...[
                        'How do I check my payment status?',
                        'How to add money to my wallet?',
                        'What if my payment fails?',
                        'How to update my account details?',
                        'How do I download payment receipts?',
                      ].map((question) => FAQItem(question: question)).toList(),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Operating Hours
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF1F2937),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.access_time, color: Colors.amber[400], size: 20),
                          const SizedBox(width: 8),
                          const Text(
                            'Operating Hours',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      OperatingHourRow(
                        day: 'Monday - Friday',
                        hours: '8:00 AM - 6:00 PM',
                        hoursColor: Colors.amber[400]!,
                      ),
                      OperatingHourRow(
                        day: 'Saturday',
                        hours: '9:00 AM - 4:00 PM',
                        hoursColor: Colors.amber[400]!,
                      ),
                      OperatingHourRow(
                        day: 'Sunday',
                        hours: 'Closed',
                        hoursColor: Colors.red[400]!,
                        showDivider: false,
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber[400]!.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.amber[400]!.withOpacity(0.2),
                          ),
                        ),
                        child: Text(
                          'Note: WhatsApp support is available 24/7 for urgent issues.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.amber[200],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Support Form
                const SupportForm(),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static void _showPhoneDialog(BuildContext context, String phoneNumber) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Customer Care Hotline'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Clipboard.setData(ClipboardData(text: phoneNumber));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Phone number copied to clipboard'),
                    backgroundColor: Colors.green[700],
                  ),
                );
                Navigator.pop(context);
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.phone, color: Colors.blue[700]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            phoneNumber,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap to copy number',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.content_copy, color: Colors.blue[700]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Customer Care Hours:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text('Monday - Friday: 8:00 AM - 6:00 PM'),
            const SizedBox(height: 8),
            const Text('Copy this number and dial from your phone app.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  static void _showWhatsAppDialog(BuildContext context, String phoneNumber) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('WhatsApp Support'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Clipboard.setData(ClipboardData(text: phoneNumber));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('WhatsApp number copied to clipboard'),
                    backgroundColor: Colors.green[700],
                  ),
                );
                Navigator.pop(context);
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Row(
                  children: [
                    Icon(Icons.chat, color: Colors.green[700]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            phoneNumber,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap to copy WhatsApp number',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.content_copy, color: Colors.green[700]),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Support Information:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text('• Available 24/7 for urgent issues'),
            const Text('• Quick response time'),
            const Text('• Support for all inquiries'),
            const SizedBox(height: 8),
            const Text(
              'Copy this number and paste it in WhatsApp to start a conversation.',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

// Contact Card Widget
class ContactCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String value;
  final String? subtext;
  final VoidCallback? onTap;

  const ContactCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.value,
    this.subtext,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[200]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.amber[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  if (subtext != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtext!,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.amber[700]),
          ],
        ),
      ),
    );
  }
}

// FAQ Item Widget
class FAQItem extends StatelessWidget {
  final String question;

  const FAQItem({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          _showFAQDetail(context, question);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  question,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                  ),
                ),
              ),
              Icon(Icons.chevron_right, size: 16, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }

  void _showFAQDetail(BuildContext context, String question) {
    // Sample FAQ answers
    final Map<String, String> faqAnswers = {
      'How do I check my payment status?':
          'You can check your payment status in the "Transactions" section of your account. Go to Dashboard > Transactions to view all your payment history with current status.',
      'How to add money to my wallet?':
          'To add money to your wallet:\n1. Go to Wallet section\n2. Click "Add Funds"\n3. Choose payment method\n4. Enter amount\n5. Confirm transaction',
      'What if my payment fails?':
          'If your payment fails:\n1. Check your internet connection\n2. Verify payment details\n3. Ensure sufficient balance\n4. Contact support if issue persists',
      'How to update my account details?':
          'Update account details:\n1. Go to Profile > Settings\n2. Click "Edit Profile"\n3. Update required fields\n4. Save changes\nNote: Some details may require verification.',
      'How do I download payment receipts?':
          'Download receipts:\n1. Go to Transactions\n2. Find the specific payment\n3. Click "View Details"\n4. Select "Download Receipt"\n5. Receipt will be saved as PDF',
    };

    final answer = faqAnswers[question] ?? 'Answer not available.';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(question),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                answer,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.amber[700], size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Need more help? Contact our support team.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.amber[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              SupportScreen._showWhatsAppDialog(context, '+234 802 772 3084');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber[600],
            ),
            child: const Text('Contact Support'),
          ),
        ],
      ),
    );
  }
}

// Operating Hour Row Widget
class OperatingHourRow extends StatelessWidget {
  final String day;
  final String hours;
  final Color hoursColor;
  final bool showDivider;

  const OperatingHourRow({
    super.key,
    required this.day,
    required this.hours,
    required this.hoursColor,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                day,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[400],
                ),
              ),
              Text(
                hours,
                style: TextStyle(
                  fontSize: 13,
                  color: hoursColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        if (showDivider) Divider(color: Colors.grey[700], thickness: 1),
      ],
    );
  }
}

// Support Ticket Model
class SupportTicket {
  final String id;
  final TicketStatus status;
  final DateTime createdAt;
  final DateTime lastUpdated;
  final String agent;
  final TicketPriority priority;
  final String message;
  final List<FilePreview>? files;

  SupportTicket({
    required this.id,
    required this.status,
    required this.createdAt,
    required this.lastUpdated,
    required this.agent,
    required this.priority,
    required this.message,
    this.files,
  });
}

enum TicketStatus { open, inProgress, resolved }

extension TicketStatusExtension on TicketStatus {
  String get displayName {
    switch (this) {
      case TicketStatus.open:
        return 'Open';
      case TicketStatus.inProgress:
        return 'In Progress';
      case TicketStatus.resolved:
        return 'Resolved';
    }
  }

  Color get color {
    switch (this) {
      case TicketStatus.open:
        return Colors.blue;
      case TicketStatus.inProgress:
        return Colors.amber;
      case TicketStatus.resolved:
        return Colors.green;
    }
  }
}

enum TicketPriority { low, medium, high }

extension TicketPriorityExtension on TicketPriority {
  String get displayName {
    switch (this) {
      case TicketPriority.low:
        return 'Low';
      case TicketPriority.medium:
        return 'Medium';
      case TicketPriority.high:
        return 'High';
    }
  }

  Color get color {
    switch (this) {
      case TicketPriority.low:
        return Colors.green;
      case TicketPriority.medium:
        return Colors.amber;
      case TicketPriority.high:
        return Colors.red;
    }
  }
}

// File Preview Model
class FilePreview {
  final String fileName;
  final FileType type;

  FilePreview({
    required this.fileName,
    required this.type,
  });
}

enum FileType { image, document }

// Agent Feedback Model
class AgentFeedback {
  final String agent;
  final String message;
  final DateTime timestamp;

  AgentFeedback({
    required this.agent,
    required this.message,
    required this.timestamp,
  });
}

// Support Form Widget
class SupportForm extends StatefulWidget {
  const SupportForm({super.key});

  @override
  State<SupportForm> createState() => _SupportFormState();
}

class _SupportFormState extends State<SupportForm> {
  final TextEditingController _messageController = TextEditingController();
  List<FilePreview> _filePreviews = [];
  bool _isSubmitting = false;
  SupportTicket? _activeTicket;
  List<AgentFeedback> _agentFeedback = [];

  final List<SupportTicket> _tickets = [
    SupportTicket(
      id: 'TKT-001245',
      status: TicketStatus.resolved,
      createdAt: DateTime(2024, 1, 15),
      lastUpdated: DateTime(2024, 1, 16),
      agent: 'Michael Chen',
      priority: TicketPriority.medium,
      message: 'Issue with payment gateway integration',
    ),
    SupportTicket(
      id: 'TKT-001189',
      status: TicketStatus.inProgress,
      createdAt: DateTime(2024, 1, 18),
      lastUpdated: DateTime(2024, 1, 19),
      agent: 'Sarah Johnson',
      priority: TicketPriority.high,
      message: 'Login authentication problems',
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _addFile() {
    // Simulate file picker
    setState(() {
      _filePreviews.add(FilePreview(
        fileName: 'document_${_filePreviews.length + 1}.pdf',
        type: FileType.document,
      ));
    });
  }

  void _removeFile(int index) {
    setState(() {
      _filePreviews.removeAt(index);
    });
  }

  Future<void> _submitTicket() async {
    if (_messageController.text.isEmpty) {
      _showSnackBar('Please enter a message', Colors.red);
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    await Future.delayed(const Duration(milliseconds: 1500));

    final newTicket = SupportTicket(
      id: 'TKT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      status: TicketStatus.open,
      createdAt: DateTime.now(),
      lastUpdated: DateTime.now(),
      agent: 'Sarah Johnson',
      priority: _filePreviews.isNotEmpty ? TicketPriority.high : TicketPriority.medium,
      message: _messageController.text,
      files: List.from(_filePreviews),
    );

    final initialFeedback = AgentFeedback(
      agent: 'Sarah Johnson',
      message: 'Thank you for contacting support. We\'ve received your request and will review it shortly. Please expect a response within 24 hours.',
      timestamp: DateTime.now(),
    );

    setState(() {
      _tickets.insert(0, newTicket);
      _activeTicket = newTicket;
      _agentFeedback = [initialFeedback];
      _isSubmitting = false;
      _messageController.clear();
      _filePreviews.clear();
    });

    _showSnackBar('Support ticket created successfully!', Colors.green);
  }

  void _viewTicket(SupportTicket ticket) {
    List<AgentFeedback> feedback = [
      AgentFeedback(
        agent: ticket.agent,
        message: ticket.status == TicketStatus.resolved
            ? 'This issue has been resolved. Please let us know if you need further assistance.'
            : 'We are currently working on your request and will update you soon.',
        timestamp: DateTime.now(),
      ),
    ];

    if (ticket.status == TicketStatus.inProgress) {
      feedback.add(
        AgentFeedback(
          agent: ticket.agent,
          message: 'Our technical team is investigating the issue. We appreciate your patience.',
          timestamp: DateTime.now().subtract(const Duration(hours: 1)),
        ),
      );
    }

    setState(() {
      _activeTicket = ticket;
      _agentFeedback = feedback;
    });
  }

  void _closeTicketView() {
    setState(() {
      _activeTicket = null;
      _agentFeedback = [];
    });
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.chat_bubble_outline, color: Colors.black, size: 20),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Support Ticket System',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    Text(
                      'Submit enquiry and track progress',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Active Ticket View
          if (_activeTicket != null) ...[
            _buildActiveTicketView(),
            const SizedBox(height: 24),
          ],

          // Message Input
          const Text(
            'Message',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _messageController,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Describe your issue or question...',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.yellow, width: 2),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // File Upload
          const Text(
            'Attachments (Optional)',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: _addFile,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.yellow, width: 2),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.yellow.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.upload, color: Colors.yellow, size: 24),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Click to upload files',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'PNG, JPG, PDF up to 10MB',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Selected Files
          if (_filePreviews.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              '${_filePreviews.length} file(s) selected',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _filePreviews.asMap().entries.map((entry) {
                final file = entry.value;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        file.type == FileType.image ? Icons.image : Icons.description,
                        size: 16,
                        color: Colors.yellow,
                      ),
                      const SizedBox(width: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 150),
                        child: Text(
                          file.fileName,
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () => _removeFile(entry.key),
                        child: const Icon(Icons.close, size: 16),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],

          const SizedBox(height: 20),

          // Submit Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitTicket,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.black,
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.confirmation_number, color: Colors.black),
                        SizedBox(width: 8),
                        Text(
                          'Create Support Ticket',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
            ),
          ),

          const SizedBox(height: 24),

          // Previous Tickets
          _buildPreviousTickets(),
        ],
      ),
    );
  }

  Widget _buildActiveTicketView() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.yellow.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.confirmation_number, color: Colors.yellow, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Ticket Details',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'ID: ${_activeTicket!.id}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _closeTicketView,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildTicketInfo(),
          const SizedBox(height: 16),
          _buildProgressBar(),
          const SizedBox(height: 16),
          _buildAgentFeedback(),
        ],
      ),
    );
  }

  Widget _buildTicketInfo() {
    return Column(
      children: [
        _buildInfoRow('Status', _activeTicket!.status.displayName, _activeTicket!.status.color),
        _buildInfoRow('Priority', _activeTicket!.priority.displayName, _activeTicket!.priority.color),
        _buildInfoRow('Agent', _activeTicket!.agent, Colors.grey[700]!),
        _buildInfoRow('Created', _formatDate(_activeTicket!.createdAt), Colors.grey[600]!),
        _buildInfoRow('Updated', _formatTime(_activeTicket!.lastUpdated), Colors.grey[600]!),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value, Color valueColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    double progress = _activeTicket!.status == TicketStatus.open
        ? 0.25
        : _activeTicket!.status == TicketStatus.inProgress
            ? 0.5
            : 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Progress', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
            Text(
              '${(progress * 100).toInt()}%',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.yellow),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.yellow),
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Submitted',
              style: TextStyle(
                fontSize: 10,
                color: _activeTicket!.status == TicketStatus.open ? Colors.yellow : Colors.grey[400],
                fontWeight: _activeTicket!.status == TicketStatus.open ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            Text(
              'In Review',
              style: TextStyle(
                fontSize: 10,
                color: _activeTicket!.status == TicketStatus.inProgress ? Colors.yellow : Colors.grey[400],
                fontWeight: _activeTicket!.status == TicketStatus.inProgress ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            Text(
              'Resolved',
              style: TextStyle(
                fontSize: 10,
                color: _activeTicket!.status == TicketStatus.resolved ? Colors.yellow : Colors.grey[400],
                fontWeight: _activeTicket!.status == TicketStatus.resolved ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAgentFeedback() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.chat, size: 20, color: Colors.yellow),
            SizedBox(width: 8),
            Text(
              'Agent Feedback',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._agentFeedback.map((feedback) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Colors.yellow.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.person, size: 12, color: Colors.yellow),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          feedback.agent,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      _formatTime(feedback.timestamp),
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  feedback.message,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildPreviousTickets() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.confirmation_number, color: Colors.yellow, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Previous Tickets',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                '${_tickets.length} total',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (_tickets.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(Icons.confirmation_number, size: 48, color: Colors.grey),
                    SizedBox(height: 12),
                    Text('No previous tickets', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            )
          else
            ..._tickets.map((ticket) {
              return InkWell(
                onTap: () => _viewTicket(ticket),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _activeTicket?.id == ticket.id
                        ? Colors.yellow.withOpacity(0.1)
                        : Colors.grey[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _activeTicket?.id == ticket.id
                          ? Colors.yellow
                          : Colors.grey[300]!,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.yellow.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.confirmation_number,
                                      color: Colors.yellow, size: 20),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        ticket.message,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1F2937),
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                            ticket.id,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Container(
                                            width: 6,
                                            height: 6,
                                            decoration: BoxDecoration(
                                              color: ticket.status.color,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            ticket.status.displayName.toLowerCase(),
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: ticket.priority.color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(Icons.visibility_outlined,
                                  size: 16, color: Colors.grey),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.person_outline, size: 12, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                ticket.agent,
                                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(Icons.calendar_today, size: 12, color: Colors.grey),
                              const SizedBox(width: 4),
                              Text(
                                _formatDate(ticket.createdAt),
                                style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${_getMonthAbbreviation(date.month)} ${date.day}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _getMonthAbbreviation(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }
}