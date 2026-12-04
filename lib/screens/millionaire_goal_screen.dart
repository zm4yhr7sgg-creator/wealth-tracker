import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/net_worth_state.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_card_entrance.dart';

class MillionaireGoalScreen extends StatefulWidget {
  final NetWorthState state;

  const MillionaireGoalScreen({super.key, required this.state});

  @override
  State<MillionaireGoalScreen> createState() => _MillionaireGoalScreenState();
}

class _MillionaireGoalScreenState extends State<MillionaireGoalScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _ageController;

  @override
  void initState() {
    super.initState();
    _ageController = TextEditingController(
      text: widget.state.targetMillionaireAge.toString(),
    );
  }

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  void _saveGoal() {
    if (!_formKey.currentState!.validate()) return;
    widget.state.updateTargetMillionaireAge(int.parse(_ageController.text));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      appBar: AppBar(title: const Text('Millionaire Goal')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: SizedBox(
              width: 460,
              child: Column(
                children: [
                  const SizedBox(height: 18),
                  Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      color: AppColors.cardBlue,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.accentYellow,
                        width: 3,
                      ),
                    ),
                    child: const Icon(
                      Icons.emoji_events,
                      color: AppColors.accentYellow,
                      size: 62,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AnimatedCardEntrance(
                    child: Card(
                      color: AppColors.cardBlue,
                      elevation: 6,
                      shadowColor: Colors.black38,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text(
                                'At what age would you like to become a millionaire?',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.accentYellow,
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 24),
                              TextFormField(
                                controller: _ageController,
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(3),
                                ],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                ),
                                decoration: InputDecoration(
                                  labelText: 'Target age',
                                  hintText: '1–100',
                                  labelStyle:
                                      const TextStyle(color: Colors.white70),
                                  hintStyle:
                                      const TextStyle(color: Colors.white54),
                                  suffixText: 'years old',
                                  suffixStyle:
                                      const TextStyle(color: Colors.white70),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: Colors.white54,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: AppColors.accentYellow,
                                      width: 2,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: Colors.redAccent,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: Colors.redAccent,
                                      width: 2,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  final age = int.tryParse(value ?? '');
                                  if (age == null || age < 1 || age > 100) {
                                    return 'Enter a whole number from 1 to 100';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton.icon(
                                onPressed: _saveGoal,
                                icon: const Icon(Icons.save_outlined),
                                label: const Text('Save Goal'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.accentYellow,
                                  foregroundColor: AppColors.cardBlue,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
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
    );
  }
}
