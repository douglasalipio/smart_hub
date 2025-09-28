import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../communication/presentation/bloc/communication_bloc.dart';
import '../../../communication/presentation/bloc/communication_event.dart';
import '../../../communication/presentation/bloc/communication_state.dart';

class CommunicationInfoForm extends StatefulWidget {
  const CommunicationInfoForm({super.key});

  @override
  State<CommunicationInfoForm> createState() => _CommunicationInfoFormState();
}

class _CommunicationInfoFormState extends State<CommunicationInfoForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  String _selectedCommunicationStyle = 'Profissional';
  bool _isChannelActive = true;

  final List<String> _communicationStyles = [
    'Profissional',
    'Amigável',
    'Casual',
    'Formal',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CommunicationBloc, CommunicationState>(
      listener: (context, state) {
        if (state is CommunicationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Canal salvo com sucesso!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.of(context).pop();
        } else if (state is CommunicationError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erro: ${state.message}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildNameField(),
              const SizedBox(height: 24),
              _buildDescriptionField(),
              const SizedBox(height: 24),
              _buildCommunicationStyleField(),
              const SizedBox(height: 24),
              _buildActiveChannelCheckbox(),
              const SizedBox(height: 32),
              _buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Nome do Canal', isRequired: true),
        const SizedBox(height: 8),
        TextFormField(
          controller: _nameController,
          decoration: InputDecoration(
            hintText: 'Ex: WhatsApp Atendimento Principal',
            hintStyle: TextStyle(
              color: Colors.grey[400],
              fontSize: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16),
          ),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Nome do canal é obrigatório';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Descrição do Canal'),
        const SizedBox(height: 8),
        TextFormField(
          controller: _descriptionController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'Descreva o propósito e uso deste canal de atendimento',
            hintStyle: TextStyle(
              color: Colors.grey[400],
              fontSize: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.blue),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16),
          ),
          style: const TextStyle(
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildCommunicationStyleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Estilo de Comunicação da IA', isRequired: true),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _selectedCommunicationStyle,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                items: _communicationStyles.map((style) {
                  return DropdownMenuItem(
                    value: style,
                    child: Text(style),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCommunicationStyle = value!;
                  });
                },
              ),
              const SizedBox(height: 12),
              Text(
                _getCommunicationStyleDescription(_selectedCommunicationStyle),
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Este estilo definirá como a IA se comunicará com os clientes em todas as interações',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActiveChannelCheckbox() {
    return Row(
      children: [
        Checkbox(
          value: _isChannelActive,
          onChanged: (value) {
            setState(() {
              _isChannelActive = value!;
            });
          },
          activeColor: Colors.black87,
        ),
        const Text(
          'Canal ativo',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildSaveButton() {
    return BlocBuilder<CommunicationBloc, CommunicationState>(
      builder: (context, state) {
        return Container(
          width: double.infinity,
          alignment: Alignment.centerRight,
          child: ElevatedButton.icon(
            onPressed: state is CommunicationLoading ? null : _onSave,
            icon: state is CommunicationLoading
                ? const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : const Icon(
                    Icons.settings,
                    size: 18,
                    color: Colors.white,
                  ),
            label: Text(
              state is CommunicationLoading ? 'Salvando...' : 'Salvar Canal',
              style: const TextStyle(
                fontSize: 16,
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
                horizontal: 24,
                vertical: 12,
              ),
              elevation: 0,
            ),
          ),
        );
      },
    );
  }

  Widget _buildFieldLabel(String label, {bool isRequired = false}) {
    return RichText(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        children: isRequired
            ? [
                const TextSpan(
                  text: ' *',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ]
            : null,
      ),
    );
  }

  String _getCommunicationStyleDescription(String style) {
    switch (style) {
      case 'Profissional':
        return 'Comunicação formal, direta e cortês. Ideal para empresas corporativas.';
      case 'Amigável':
        return 'Tom caloroso e acolhedor, mantendo profissionalismo.';
      case 'Casual':
        return 'Linguagem descontraída e próxima ao cliente.';
      case 'Formal':
        return 'Extremamente formal e protocolar.';
      default:
        return '';
    }
  }

  void _onSave() {
    if (_formKey.currentState!.validate()) {
      context.read<CommunicationBloc>().add(
            CommunicationCreateRequested(
              name: _nameController.text.trim(),
              phone: _descriptionController.text.trim(),
              type: 'WhatsApp', // Tipo padrão
              theme: _selectedCommunicationStyle,
              status: _isChannelActive ? 'Ativo' : 'Inativo',
            ),
          );
    }
  }
}