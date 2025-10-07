import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'document_final_fill_screen.dart';

class FillFormScreen extends StatefulWidget {
  final String docTitle;
  const FillFormScreen({super.key, required this.docTitle});

  @override
  State<FillFormScreen> createState() => _FillFormScreenState();
}

class _FillFormScreenState extends State<FillFormScreen> {
  final _name = TextEditingController(text: 'Acme Corporation');
  final _bizId = TextEditingController(text: '123-456-789');
  final _address =
      TextEditingController(text: '123 MG Road, Andheri East, Mumbai');
  final _date = TextEditingController(text: '22/08/2025');
  final _agent = TextEditingController(text: 'Ritik Ray');

  @override
  void dispose() {
    _name.dispose();
    _bizId.dispose();
    _address.dispose();
    _date.dispose();
    _agent.dispose();
    super.dispose();
  }

  InputDecoration _dec(String label, {bool ai = false}) {
    return InputDecoration(
      labelText: label,
      suffixText: ai ? 'AI-filled' : null,
      suffixStyle: const TextStyle(color: Color(0xFF9AA1A9)),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text('Fill Form'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          children: [
            // Info banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF4FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: Color(0xFF2F6BFF)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'We’ve pre-filled this form based on your document. Please review and make changes if needed.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.black.withOpacity(0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextField(controller: _name, decoration: _dec('Name', ai: true)),
            const SizedBox(height: 12),
            TextField(controller: _bizId, decoration: _dec('Business ID')),
            const SizedBox(height: 12),
            TextField(controller: _address, decoration: _dec('Address', ai: true)),
            const SizedBox(height: 12),
            TextField(
              controller: _date,
              decoration: _dec('Date of Incorporation'),
              keyboardType: TextInputType.datetime,
            ),
            const SizedBox(height: 12),
            TextField(controller: _agent, decoration: _dec('Registered Agent', ai: true)),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  HapticFeedback.mediumImpact();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DocumentFinalFillScreen(
                        docTitle: widget.docTitle,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2F6BFF),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Submit Form'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black87,
                  side: BorderSide(color: Colors.black.withOpacity(0.15)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Cancel'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
