import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../upload/upload_document_screen.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> with TickerProviderStateMixin {
  int _currentSegment = 0;

  // Mock data — purely frontend; no backend.
  final List<_IncompleteForm> _incomplete = const [
    _IncompleteForm(
      title: 'Business Registration Form',
      subtitle: 'Pending - Upload required documents',
      color: Color(0xFFF4E8E3),
      icon: Icons.description_outlined,
    ),
    _IncompleteForm(
      title: 'Tax Compliance Checklist',
      subtitle: 'Pending - Complete all steps',
      color: Color(0xFFFBE6E4),
      icon: Icons.fact_check_outlined,
    ),
  ];

  final List<_CompletedForm> _completed = const [
    _CompletedForm(title: 'Business Registration Form'),
    _CompletedForm(title: 'Tax Identification Form'),
    _CompletedForm(title: 'Operating Agreement'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Forms'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.3,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _SegmentedControl(
                current: _currentSegment,
                onChanged: (v) => setState(() => _currentSegment = v),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.02),
                        end: Offset.zero,
                      ).animate(anim),
                      child: child,
                    ),
                  ),
                  child: _currentSegment == 0
                      ? _buildIncomplete(context, key: const ValueKey('incomplete'))
                      : _buildCompleted(key: const ValueKey('completed')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIncomplete(BuildContext context, {Key? key}) {
    return ListView(
      key: key,
      children: [
        for (final f in _incomplete) _IncompleteCard(form: f, onContinue: () {
          // Navigate into the upload/scan/verify flow
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const UploadDocumentScreen()),
          );
        }),
        const SizedBox(height: 16),
        // Decorative large image from the provided source URL (as requested).
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/Incomplete%20form-taF86Ltu8mwzrGfQbqwJHrpI6jVEvu.png', // Source URL from the user
            height: 200,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 16),
        const Center(
          child: Column(
            children: [
              SizedBox(height: 4),
              Text(
                'No pending forms',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'You have no incomplete forms at the moment. Start a new form to begin.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildCompleted({Key? key}) {
    return ListView.separated(
      key: key,
      itemCount: _completed.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, i) {
        final item = _completed[i];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          title: Text(
            item.title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: const Text('All documents submitted and verified.'),
          trailing: const _GreenDot(),
        );
      },
    );
  }
}

class _SegmentedControl extends StatelessWidget {
  final int current;
  final ValueChanged<int> onChanged;

  const _SegmentedControl({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    // Cupertino segmented to match the pill design
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFE9EFF5),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          _Pill(
            text: 'Incomplete',
            selected: current == 0,
            onTap: () => onChanged(0),
          ),
          _Pill(
            text: 'Completed',
            selected: current == 1,
            onTap: () => onChanged(1),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _Pill({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    )
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? Colors.black : Colors.black54,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _IncompleteCard extends StatelessWidget {
  final _IncompleteForm form;
  final VoidCallback onContinue;

  const _IncompleteCard({required this.form, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: texts and button
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // "Pending" label in blue tone
                Text(
                  'Pending',
                  style: TextStyle(
                    color: Colors.blue.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  form.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  form.subtitle,
                  style: const TextStyle(
                    color: Colors.black54,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 10),
                // Light gray "Continue" pill button
                TextButton(
                  onPressed: onContinue,
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFFE8EDF3),
                    foregroundColor: Colors.black87,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textStyle: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Right: thumbnail tile
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              color: form.color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(form.icon, size: 40, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class _GreenDot extends StatelessWidget {
  const _GreenDot();

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.circle, color: Color(0xFF2ECC71), size: 14);
  }
}

class _IncompleteForm {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;

  const _IncompleteForm({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
  });
}

class _CompletedForm {
  final String title;

  const _CompletedForm({required this.title});
}
