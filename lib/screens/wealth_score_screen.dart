import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/net_worth_state.dart';
import 'wealth_score_info_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/wealth_score_gauge.dart';

class WealthScoreScreen extends StatefulWidget {
  final NetWorthState state;

  const WealthScoreScreen({super.key, required this.state});

  @override
  State<WealthScoreScreen> createState() => _WealthScoreScreenState();
}

class _WealthScoreScreenState extends State<WealthScoreScreen> {
  final _ageFormKey = GlobalKey<FormState>();
  late final TextEditingController _ageController;

  @override
  void initState() {
    super.initState();
    _ageController = TextEditingController(
      text: widget.state.currentAge?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _ageController.dispose();
    super.dispose();
  }

  void _saveCurrentAge() {
    if (!_ageFormKey.currentState!.validate()) return;
    widget.state.updateCurrentAge(int.parse(_ageController.text));
    FocusScope.of(context).unfocus();
  }

  void _openScoreInformation() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => WealthScoreInfoScreen(state: widget.state),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlue,
      appBar: AppBar(title: const Text('Wealth Score')),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: widget.state,
          builder: (context, _) {
            final age = widget.state.currentAge;
            final score = widget.state.wealthScore;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: SizedBox(
                  width: 560,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 8),
                      const Text(
                        'YOUR WEALTH SCORE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.8,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$score',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.accentYellow,
                          fontSize: 68,
                          height: 1.1,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'out of 100',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white70, fontSize: 15),
                      ),
                      const SizedBox(height: 8),
                      Card(
                        color: AppColors.cardBlue,
                        elevation: 6,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(8, 10, 8, 4),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  WealthScoreGauge(score: score),
                                  Positioned(
                                    top: 2,
                                    right: 6,
                                    child: IconButton(
                                      tooltip: 'How your score works',
                                      onPressed: _openScoreInformation,
                                      style: IconButton.styleFrom(
                                        foregroundColor:
                                            AppColors.accentYellow,
                                        backgroundColor: Colors.white10,
                                        side: const BorderSide(
                                          color: Colors.white24,
                                        ),
                                        shape: const CircleBorder(),
                                        fixedSize: const Size(38, 38),
                                      ),
                                      icon: const Icon(
                                        Icons.info_outline,
                                        size: 21,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                age == null
                                    ? 'Add your current age to calculate your score'
                                    : 'Your score: $score',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: AppColors.accentYellow,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      _CurrentAgeCard(
                        formKey: _ageFormKey,
                        controller: _ageController,
                        hasSavedAge: age != null,
                        onSave: _saveCurrentAge,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CurrentAgeCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController controller;
  final bool hasSavedAge;
  final VoidCallback onSave;

  const _CurrentAgeCard({
    required this.formKey,
    required this.controller,
    required this.hasSavedAge,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardBlue,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Your Current Age',
                style: TextStyle(
                  color: AppColors.accentYellow,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'This is your age today, separate from your millionaire goal age.',
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: controller,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                style: const TextStyle(color: Colors.white, fontSize: 20),
                decoration: _scoreInputDecoration('Current age in years'),
                validator: (value) {
                  final age = int.tryParse(value ?? '');
                  if (age == null || age < 1 || age > 100) {
                    return 'Enter a whole number from 1 to 100';
                  }
                  return null;
                },
                onFieldSubmitted: (_) => onSave(),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentYellow,
                  foregroundColor: AppColors.cardBlue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Text(
                  hasSavedAge ? 'Update Current Age' : 'Save Current Age',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

InputDecoration _scoreInputDecoration(String label) => InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.white54),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.accentYellow, width: 2),
      ),
    );
