import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 

class PaymentForm extends StatefulWidget {
  final Function(Map<String, dynamic>)? onPaymentSuccess;

  const PaymentForm({super.key, this.onPaymentSuccess});

  @override
  State<PaymentForm> createState() => _PaymentFormState();
}

class _PaymentFormState extends State<PaymentForm> {
  // USSD codes mapping
  static const Map<String, String> ussdCodes = {
    'Access Bank': '901',
    'GTBank': '737',
    'Zenith Bank': '966',
    'UBA': '919',
    'First Bank': '894',
    'Fidelity Bank': '770',
    'FCMB': '329',
    'Stanbic Bank': '909',
    'Union Bank': '826',
    'Sterling Bank': '822',
    'Wema Bank': '945',
    'Ecobank': '326',
    'Polaris Bank': '833',
    'Keystone Bank': '7111',
    'Heritage Bank': '745',
  };

  late String _payWith;
  late TextEditingController _lampNoController;
  late TextEditingController _amountController;
  late TextEditingController _virtualAccountController;
  late TextEditingController _bankSearchController;
  late bool _isGenerating;
  late bool _copied;
  late bool _copiedUSSD;
  late String _selectedBank;
  late bool _showUSSDMessage;
  late List<String> _suggestions;
  late bool _isValidLampNo;
  late String _ussdCodeToDial;

  // Calculate due date
  final DateTime dueDate = DateTime(2025, 12, 22);
  int get _daysUntilDue => dueDate.difference(DateTime.now()).inDays;

  @override
  void initState() {
    super.initState();
    _payWith = 'card';
    _lampNoController = TextEditingController();
    _amountController = TextEditingController();
    _virtualAccountController = TextEditingController();
    _bankSearchController = TextEditingController();
    _isGenerating = false;
    _copied = false;
    _copiedUSSD = false;
    _selectedBank = '';
    _showUSSDMessage = false;
    _suggestions = [];
    _isValidLampNo = false;
    _ussdCodeToDial = '';

    // Listen to lamp number changes
    _lampNoController.addListener(_verifyLampNo);
    _bankSearchController.addListener(_updateSuggestions);
  }

  @override
  void dispose() {
    _lampNoController.dispose();
    _amountController.dispose();
    _virtualAccountController.dispose();
    _bankSearchController.dispose();
    super.dispose();
  }

  void _verifyLampNo() {
    final lampNo = _lampNoController.text;
    if (lampNo.length == 9) {
      final isValid = RegExp(r'^\d{9}$').hasMatch(lampNo);
      setState(() {
        _isValidLampNo = isValid;
      });

      if (_payWith == 'ussd' &&
          _selectedBank.isNotEmpty &&
          ussdCodes.containsKey(_selectedBank) &&
          isValid) {
        final ussdCode = '*${ussdCodes[_selectedBank]}*000*697+${lampNo}#';
        setState(() {
          _ussdCodeToDial = ussdCode;
        });
      }
    } else {
      setState(() {
        _isValidLampNo = false;
      });
    }
  }

  void _updateSuggestions() {
    final search = _bankSearchController.text.trim();
    if (search.isNotEmpty) {
      final filtered = ussdCodes.keys
          .where((bank) => bank.toLowerCase().contains(search.toLowerCase()))
          .toList();
      setState(() {
        _suggestions = filtered;
      });
    } else {
      setState(() {
        _suggestions = [];
      });
    }
  }

  Future<void> _generateVirtualAccount() async {
    if (_isGenerating) return;

    setState(() {
      _isGenerating = true;
    });

    await Future.delayed(const Duration(milliseconds: 1500));

    final account = (1000000000 + DateTime.now().millisecondsSinceEpoch % 9000000000)
        .toString()
        .substring(0, 10);
    setState(() {
      _virtualAccountController.text = account;
      _isGenerating = false;
    });
  }

  Future<void> _handleCopyAccount() async {
    if (_virtualAccountController.text.isEmpty) return;

    await Clipboard.setData(
      ClipboardData(text: _virtualAccountController.text),
    );

    // Show snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Account number ${_virtualAccountController.text} has been copied.',
        ),
        duration: const Duration(seconds: 2),
      ),
    );

    setState(() {
      _copied = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _copied = false;
        });
      }
    });
  }

  Future<void> _handleCopyUSSD() async {
    if (_ussdCodeToDial.isEmpty && _selectedBank.isEmpty) return;

    final codeToCopy = _ussdCodeToDial.isNotEmpty
        ? _ussdCodeToDial
        : '*${ussdCodes[_selectedBank]}*000*697+${_lampNoController.text.isNotEmpty ? _lampNoController.text : "LampNumber"}#';

    await Clipboard.setData(ClipboardData(text: codeToCopy));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('USSD code has been copied.\n\n$codeToCopy'),
        duration: const Duration(seconds: 2),
      ),
    );

    setState(() {
      _copiedUSSD = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _copiedUSSD = false;
        });
      }
    });
  }

  void _handleGetUSSD() {
    final bankSearch = _bankSearchController.text.trim();
    if (bankSearch.isEmpty) {
      _showAlert('Bank Required', 'Please enter a bank name');
      return;
    }

    final bankName = ussdCodes.keys.firstWhere(
      (bank) => bank.toLowerCase().contains(bankSearch.toLowerCase()),
      orElse: () => '',
    );

    if (bankName.isNotEmpty) {
      setState(() {
        _selectedBank = bankName;
        _showUSSDMessage = true;
        _suggestions = [];
      });

      if (_lampNoController.text.length == 9 &&
          RegExp(r'^\d{9}$').hasMatch(_lampNoController.text)) {
        final ussdCode = '*${ussdCodes[bankName]}*000*697+${_lampNoController.text}#';
        setState(() {
          _ussdCodeToDial = ussdCode;
        });
      }
    } else {
      _showAlert('Bank Not Found',
          'The bank you entered was not found. Please check the name and try again.');
    }
  }

  void _handleSuggestionClick(String bank) {
    setState(() {
      _bankSearchController.text = bank;
      _suggestions = [];
      _selectedBank = bank;
      _showUSSDMessage = true;
    });

    if (_lampNoController.text.length == 9 &&
        RegExp(r'^\d{9}$').hasMatch(_lampNoController.text) &&
        ussdCodes.containsKey(bank)) {
      final ussdCode = '*${ussdCodes[bank]}*000*697+${_lampNoController.text}#';
      setState(() {
        _ussdCodeToDial = ussdCode;
      });
    }
  }

  void _handleDialUSSD() {
    if (_ussdCodeToDial.isEmpty) return;

    _showAlert('Dial USSD Code', 'USSD Code: $_ussdCodeToDial\n\nCopy this code and dial on your phone.');
  }

  void _handlePayment() {
    final lampNo = _lampNoController.text;
    final amount = _amountController.text;

    if (lampNo.isEmpty || amount.isEmpty) {
      _showAlert('Missing Information', 'Please enter Lamp Number and Amount');
      return;
    }

    if (lampNo.length != 9 || !RegExp(r'^\d{9}$').hasMatch(lampNo)) {
      _showAlert('Invalid Lamp Number', 'Please enter a valid 9-digit Lamp Number');
      return;
    }

    if (_payWith == 'ussd' && _selectedBank.isEmpty) {
      _showAlert('Bank Selection Required', 'Please select a bank for USSD payment');
      return;
    }

    widget.onPaymentSuccess?.call({
      'paymentMethod': _payWith,
      'amount': amount,
    });

    final methodName = _payWith == 'card'
        ? 'Card'
        : _payWith == 'ussd'
            ? 'USSD'
            : 'Virtual Account';

    _showAlert(
      'Payment Processing',
      'Payment of ₦$amount initiated successfully via $methodName.\n\nYou will receive a confirmation shortly.',
    );
  }

  void _showAlert(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  String _formatAmount(String text) {
    // Remove non-numeric characters except decimal point
    final numericText = text.replaceAll(RegExp(r'[^0-9.]'), '');

    // Ensure only one decimal point
    final parts = numericText.split('.');
    if (parts.length > 2) {
      return '${parts[0]}.${parts.sublist(1).join()}';
    }

    return numericText;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Due Date Reminder
            _buildDueDateReminder(),
            const SizedBox(height: 16),

            // Enter Lamp Number
            _buildInputGroup(
              label: 'Enter Lamp No.',
              controller: _lampNoController,
              hintText: 'e.g. 003842109',
              keyboardType: TextInputType.number,
              maxLength: 9,
              isValid: _lampNoController.text.length == 9 && _isValidLampNo,
              onChanged: (value) {
                // Allow only digits
                final digits = value.replaceAll(RegExp(r'\D'), '');
                if (digits != value) {
                  _lampNoController.text = digits;
                  _lampNoController.selection = TextSelection.fromPosition(
                    TextPosition(offset: digits.length),
                  );
                }
              },
            ),
            const SizedBox(height: 14),

            // Enter Amount
            _buildInputGroup(
              label: 'Enter Amount',
              controller: _amountController,
              hintText: '₦0.00',
              keyboardType: TextInputType.number,
              onChanged: (value) {
                final formatted = _formatAmount(value);
                if (formatted != value) {
                  _amountController.text = formatted;
                  _amountController.selection = TextSelection.fromPosition(
                    TextPosition(offset: formatted.length),
                  );
                }
              },
            ),
            const SizedBox(height: 14),

            // Payment Method
            _buildPaymentMethodSelector(),
            const SizedBox(height: 14),

            // Payment Details Section
            if (_payWith == 'card') _buildCardDetailsSection(),
            if (_payWith == 'ussd') _buildUSSDDetailsSection(),
            if (_payWith == 'virtualAccount') _buildVirtualAccountSection(),

            // Submit Button
            const SizedBox(height: 14),
            _buildSubmitButton(),

            // Report Issue
            const SizedBox(height: 14),
            _buildReportButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDueDateReminder() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5E6),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFFFD166)),
      ),
      child: Row(
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(
              color: const Color(0xFFFF6B35),
              borderRadius: BorderRadius.circular(3.5),
            ),
          ),
          const SizedBox(width: 7),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '$_daysUntilDue days left',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFFF6B35),
                  ),
                ),
                const TextSpan(text: ' • '),
                const TextSpan(text: 'Due: 22-Dec-2025'),
              ],
            ),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputGroup({
    required String label,
    required TextEditingController controller,
    required String hintText,
    required TextInputType keyboardType,
    int? maxLength,
    bool isValid = false,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(color: Color(0xFF999999)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7),
              borderSide: BorderSide(
                color: isValid ? const Color(0xFF10B981) : const Color(0xFFE0E0E0),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(7),
              borderSide: BorderSide(
                color: isValid ? const Color(0xFF10B981) : const Color(0xFFE0E0E0),
              ),
            ),
            filled: true,
            fillColor: isValid ? const Color(0xFFF0FDF4) : const Color(0xFFFAFAFA),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            counterText: '',
          ),
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF1A1A1A),
          ),
          keyboardType: keyboardType,
          maxLength: maxLength,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildPaymentMethodSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pay With',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 5),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            border: Border.all(color: const Color(0xFFE0E0E0)),
            color: const Color(0xFFFAFAFA),
          ),
          child: Row(
            children: [
              _buildPaymentMethodButton('card', 'Card'),
              Container(
                width: 1,
                height: 36,
                color: const Color(0xFFE0E0E0),
              ),
              _buildPaymentMethodButton('ussd', 'USSD'),
              Container(
                width: 1,
                height: 36,
                color: const Color(0xFFE0E0E0),
              ),
              _buildPaymentMethodButton('virtualAccount', 'Virtual Account'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodButton(String value, String label) {
    final isActive = _payWith == value;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _payWith = value;
            if (value == 'virtualAccount' && _virtualAccountController.text.isEmpty) {
              _generateVirtualAccount();
            }
          });
        },
        child: Container(
          height: 36,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFFFD700) : Colors.transparent,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isActive ? const Color(0xFF1A1A1A) : const Color(0xFF666666),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCardDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Enter Card Details',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        const SizedBox(height: 10),
        // Card logos - You'll need to add these images to your assets
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Placeholder for card logos - Add actual images
            Container(
              width: 40,
              height: 26,
              color: Colors.grey[200],
              child: const Center(child: Text('VISA')),
            ),
            Container(
              width: 40,
              height: 26,
              color: Colors.grey[200],
              child: const Center(child: Text('MC')),
            ),
            Container(
              width: 40,
              height: 26,
              color: Colors.grey[200],
              child: const Center(child: Text('VERVE')),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const TextField(
          decoration: InputDecoration(
            labelText: 'Card Number',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'MM/YY',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                decoration: const InputDecoration(
                  labelText: 'CVV',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                obscureText: true,
                maxLength: 4,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUSSDDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'USSD Payment',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Center(
                child: Text(
                  '*',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Search Bank',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 5),
            TextField(
              controller: _bankSearchController,
              decoration: InputDecoration(
                hintText: 'Type bank name...',
                hintStyle: const TextStyle(color: Color(0xFF999999)),
                prefixIcon: const Icon(Icons.search, size: 16, color: Color(0xFF666666)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
                filled: true,
                fillColor: const Color(0xFFFAFAFA),
              ),
              onChanged: (value) {
                setState(() {
                  _showUSSDMessage = false;
                });
              },
            ),
            if (_suggestions.isNotEmpty) ...[
              Container(
                margin: const EdgeInsets.only(top: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                constraints: const BoxConstraints(maxHeight: 180),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _suggestions.length,
                  itemBuilder: (context, index) {
                    final bank = _suggestions[index];
                    return ListTile(
                      title: Text(bank),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F9FA),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          ussdCodes[bank]!,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF3B82F6),
                          ),
                        ),
                      ),
                      onTap: () => _handleSuggestionClick(bank),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: _bankSearchController.text.trim().isEmpty ? null : _handleGetUSSD,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFFD700),
            foregroundColor: const Color(0xFF1A1A1A),
            minimumSize: const Size(double.infinity, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(7),
              side: const BorderSide(color: Color(0xFFE6C300)),
            ),
          ),
          child: const Text(
            'Get USSD Code',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
        if (_showUSSDMessage && _selectedBank.isNotEmpty && ussdCodes.containsKey(_selectedBank)) ...[
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Payment Instruction',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Text.rich(
                  TextSpan(
                    children: [
                      const TextSpan(text: 'Dear customer, to make payment through '),
                      TextSpan(
                        text: _selectedBank,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const TextSpan(text: ' dial '),
                      TextSpan(
                        text: '*${ussdCodes[_selectedBank]}*000*697+${_lampNoController.text.isEmpty ? "LampNumber" : _lampNoController.text}#',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const TextSpan(text: ', then enter your transfer PIN to complete the payment.'),
                    ],
                  ),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF5E6),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: const Color(0xFFFFD166)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'USSD CODE:',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF666666),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _ussdCodeToDial.isEmpty
                          ? '*${ussdCodes[_selectedBank]}*000*697+${_lampNoController.text.isEmpty ? "LampNumber" : _lampNoController.text}#'
                          : _ussdCodeToDial,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _handleCopyUSSD,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _copiedUSSD ? const Color(0xFF10B981) : const Color(0xFFFFD700),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                            icon: Icon(
                              _copiedUSSD ? Icons.check : Icons.copy,
                              size: 14,
                            ),
                            label: Text(_copiedUSSD ? 'Copied' : 'Copy'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _handleDialUSSD,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF10B981),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                            icon: const Icon(Icons.call, size: 14),
                            label: const Text('Dial'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildVirtualAccountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Virtual Account',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Icon(Icons.business, size: 16, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (_isGenerating)
          Column(
            children: [
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFFD700)),
              ),
              const SizedBox(height: 8),
              const Text(
                'Generating account...',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF666666),
                ),
              ),
            ],
          )
        else if (_virtualAccountController.text.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ACCOUNT NUMBER',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF666666),
                ),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: const Color(0xFFE0E0E0)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _virtualAccountController.text,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _handleCopyAccount,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _copied ? const Color(0xFF10B981) : const Color(0xFFFFD700),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      ),
                      icon: Icon(
                        _copied ? Icons.check : Icons.copy,
                        size: 14,
                      ),
                      label: Text(_copied ? 'Copied' : 'Copy'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'BANK NAME',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF666666),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'SunPay Bank',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ACCOUNT NAME',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF666666),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'SunPay/Taiwo Adelaja',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: const Color(0xFF3B82F6)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.info, size: 14, color: Color(0xFF3B82F6)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Transfer the exact amount to this account. Payment will be confirmed within 5 minutes.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          )
        else
          ElevatedButton(
            onPressed: _generateVirtualAccount,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD700),
              foregroundColor: const Color(0xFF1A1A1A),
              minimumSize: const Size(double.infinity, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
                side: const BorderSide(color: Color(0xFFE6C300)),
              ),
            ),
            child: const Text(
              'Generate Virtual Account',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    final isEnabled = _lampNoController.text.isNotEmpty &&
        _amountController.text.isNotEmpty &&
        (_payWith != 'ussd' || _selectedBank.isNotEmpty);

    return ElevatedButton(
      onPressed: isEnabled ? _handlePayment : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFFD700),
        foregroundColor: const Color(0xFF1A1A1A),
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(7),
          side: const BorderSide(color: Color(0xFFE6C300)),
        ),
        disabledBackgroundColor: const Color(0xFFE0E0E0),
      ),
      child: Text(
        _payWith == 'card'
            ? 'Pay Now'
            : _payWith == 'ussd'
                ? 'Continue'
                : 'I\'ve Made Transfer',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildReportButton() {
    return Center(
      child: TextButton(
        onPressed: () {
          // Handle report issue
        },
        child: const Text(
          'Report an Issue',
          style: TextStyle(
            color: Color(0xFF666666),
            fontSize: 12,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }
}