import 'package:flutter/material.dart';

import '../../../communication/presentation/pages/create_communication_page.dart';

class HomeActionButtons extends StatelessWidget {
  const HomeActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildOutlinedButton(
          label: 'Novo Negócio',
          icon: Icons.business,
          onPressed: () => _onNovoNegocioPressed(context),
        ),
        const SizedBox(width: 12),
        _buildFilledButton(
          label: 'Novo Canal',
          icon: Icons.add,
          onPressed: () => _onNovoCanalPressed(context),
        ),
      ],
    );
  }

  Widget _buildOutlinedButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(
        icon,
        size: 18,
        color: Colors.grey[700],
      ),
      label: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
        ),
      ),
      style: OutlinedButton.styleFrom(
        side: BorderSide(
          color: Colors.grey[300]!,
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.grey[700],
        elevation: 0,
      ).copyWith(
        overlayColor: WidgetStateProperty.all(
          Colors.grey[100],
        ),
      ),
    );
  }

  Widget _buildFilledButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: const Icon(
        Icons.add,
        size: 18,
        color: Colors.white,
      ),
      label: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        elevation: 0,
      ).copyWith(
        overlayColor: WidgetStateProperty.all(
          Colors.black54,
        ),
      ),
    );
  }

  void _onNovoNegocioPressed(BuildContext context) {
    // TODO: Implement navigation to create business page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Navegando para criar novo negócio...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onNovoCanalPressed(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CreateCommunicationPage(),
      ),
    );
  }
}