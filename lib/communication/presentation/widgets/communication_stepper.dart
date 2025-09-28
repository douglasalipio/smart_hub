import 'package:flutter/material.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

import '../../../communication_info/presentation/pages/communication_info_page.dart';
import '../../../communication_schedule/presentation/pages/communication_schedule_page.dart';
import '../../../communication_theme/presentation/pages/communication_theme_page.dart';

class CommunicationStepper extends StatefulWidget {
  const CommunicationStepper({super.key});

  @override
  State<CommunicationStepper> createState() => _CommunicationStepperState();
}

class _CommunicationStepperState extends State<CommunicationStepper> {
  int _currentStep = 0;
  final PageController _pageController = PageController();

  final List<StepInfo> _steps = [
    StepInfo(
      title: 'Básicas',
      description: 'Informações do canal',
    ),
    StepInfo(
      title: 'Horários',
      description: 'Funcionamento',
    ),
    StepInfo(
      title: 'Funcionalidades',
      description: 'Recursos personalizados',
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildStepIndicator(),
        const SizedBox(height: 32),
        Expanded(
          child: PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              CommunicationStepWrapper(
                currentStep: 0,
                totalSteps: _steps.length,
                onNext: _nextStep,
                onPrevious: null,
                showSave: false,
                child: const CommunicationInfoPage(),
              ),
              CommunicationStepWrapper(
                currentStep: 1,
                totalSteps: _steps.length,
                onNext: _nextStep,
                onPrevious: _previousStep,
                showSave: false,
                child: const CommunicationSchedulePage(),
              ),
              CommunicationStepWrapper(
                currentStep: 2,
                totalSteps: _steps.length,
                onNext: null,
                onPrevious: _previousStep,
                showSave: true,
                child: const CommunicationThemePage(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStepIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          StepProgressIndicator(
            totalSteps: _steps.length,
            currentStep: _currentStep + 1,
            size: 40,
            selectedColor: Colors.blue,
            unselectedColor: Colors.grey[300]!,
            customStep: (index, color, _) => _buildStepCircle(index, color),
            onTap: (index) => () => _goToStep(index),
          ),
          const SizedBox(height: 16),
          _buildStepLabels(),
        ],
      ),
    );
  }

  Widget _buildStepCircle(int index, Color color) {
    final isCompleted = index < _currentStep;
    final isActive = index == _currentStep;

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted ? Colors.green : color,
        border: Border.all(
          color: isActive ? Colors.blue : Colors.grey[300]!,
          width: isActive ? 2 : 1,
        ),
      ),
      child: Center(
        child: isCompleted
            ? const Icon(
                Icons.check,
                color: Colors.white,
                size: 20,
              )
            : Text(
                '${index + 1}',
                style: TextStyle(
                  color: isActive ? Colors.white : Colors.grey[600],
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
      ),
    );
  }

  Widget _buildStepLabels() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: _steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;
        final isActive = index == _currentStep;

        return Expanded(
          child: Column(
            children: [
              Text(
                step.title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive ? Colors.black87 : Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                step.description,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() {
        _currentStep++;
      });
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToStep(int step) {
    if (step >= 0 && step < _steps.length) {
      setState(() {
        _currentStep = step;
      });
      _pageController.animateToPage(
        step,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }
}

class CommunicationStepWrapper extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final bool showSave;
  final Widget child;

  const CommunicationStepWrapper({
    required this.currentStep,
    required this.totalSteps,
    required this.onNext,
    required this.onPrevious,
    required this.showSave,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: child),
        _buildNavigationButtons(context),
      ],
    );
  }

  Widget _buildNavigationButtons(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (onPrevious != null)
            OutlinedButton.icon(
              onPressed: onPrevious,
              icon: const Icon(Icons.arrow_back),
              label: const Text('Anterior'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.grey[700],
                side: BorderSide(color: Colors.grey[300]!),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            )
          else
            const SizedBox.shrink(),

          if (onNext != null)
            ElevatedButton.icon(
              onPressed: onNext,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Próximo'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                elevation: 0,
              ),
            )
          else if (showSave)
            ElevatedButton.icon(
              onPressed: () {
                // Trigger save from the current page
                _triggerSave(context);
              },
              icon: const Icon(Icons.settings),
              label: const Text('Salvar Canal'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                elevation: 0,
              ),
            ),
        ],
      ),
    );
  }

  void _triggerSave(BuildContext context) {
    // Find the CommunicationThemePage and trigger its save method
    // This is done by looking for the button in the child widget tree
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Funcionalidade de salvar será implementada pelo componente filho'),
        duration: Duration(seconds: 1),
      ),
    );
  }
}

class StepInfo {
  final String title;
  final String description;

  const StepInfo({
    required this.title,
    required this.description,
  });
}