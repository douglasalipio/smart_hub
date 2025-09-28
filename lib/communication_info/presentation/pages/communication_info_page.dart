import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../communication/presentation/bloc/communication_bloc.dart';
import '../../../communication/presentation/bloc/communication_event.dart';
import '../../../communication/presentation/bloc/communication_state.dart';

class CommunicationInfoPage extends StatefulWidget {
  const CommunicationInfoPage({super.key});

  @override
  State<CommunicationInfoPage> createState() => _CommunicationInfoPageState();
}

class _CommunicationInfoPageState extends State<CommunicationInfoPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedTheme = 'Profissional';
  String _selectedCommunicationType = 'WhatsApp';
  bool _isChannelActive = true;

  final List<String> _themes = [
    'Profissional',
    'Amigável',
    'Casual',
    'Formal',
  ];

  final List<String> _communicationTypes = [
    'WhatsApp',
    'Instagram',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _phoneController.dispose();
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
              _buildPhoneField(),
              const SizedBox(height: 24),
              _buildCommunicationTypeField(),
              const SizedBox(height: 24),
              _buildDescriptionField(),
              const SizedBox(height: 24),
              _buildThemeField(),
              const SizedBox(height: 24),
              _buildActiveChannelCheckbox(),
              const SizedBox(height: 32),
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
              color: Colors.grey[400] ?? Colors.grey,
              fontSize: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300] ?? Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300] ?? Colors.grey),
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

  Widget _buildCommunicationTypeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Tipo da Comunicação', isRequired: true),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300] ?? Colors.grey),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCommunicationType,
              isExpanded: true,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
              items: _communicationTypes.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Row(
                    children: [
                      Icon(
                        type == 'WhatsApp' ? Icons.message : Icons.camera_alt,
                        color: type == 'WhatsApp' ? Colors.green : Colors.purple,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Text(type),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCommunicationType = value!;
                });
              },
            ),
          ),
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
              color: Colors.grey[400] ?? Colors.grey,
              fontSize: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300] ?? Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300] ?? Colors.grey),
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

  Widget _buildThemeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Tema do Agente', isRequired: true),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200] ?? Colors.grey),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedTheme,
                    isExpanded: true,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.black54,
                      size: 24,
                    ),
                    items: _themes.map((theme) {
                      return DropdownMenuItem(
                        value: theme,
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: _getThemeColor(theme),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              theme,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedTheme = value!;
                      });
                    },
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50] ?? Colors.grey.shade50,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getThemeDescription(_selectedTheme),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700] ?? Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Este tema definirá como o agente se comportará e se comunicará com os clientes',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500] ?? Colors.grey,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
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

  String _getThemeDescription(String theme) {
    switch (theme) {
      case 'Profissional':
        return 'Agente com comunicação formal, direta e cortês. Uso de linguagem técnica apropriada, saudações padronizadas e tratamento respeitoso. Ideal para empresas corporativas e atendimento B2B.';
      case 'Amigável':
        return 'Agente com tom caloroso e acolhedor, mantendo profissionalismo. Uso de emojis moderado, linguagem próxima mas respeitosa. Perfeito para marcas que valorizam relacionamento.';
      case 'Casual':
        return 'Agente com linguagem descontraída e próxima ao cliente. Comunicação informal, uso de gírias apropriadas e tom jovem. Ideal para marcas modernas e público jovem.';
      case 'Formal':
        return 'Agente extremamente formal e protocolar. Linguagem cerimonosa, tratamento por "Senhor/Senhora", evita contrações. Adequado para setores conservadores como jurídico e financeiro.';
      default:
        return '';
    }
  }

  Color _getThemeColor(String theme) {
    switch (theme) {
      case 'Profissional':
        return Colors.blue;
      case 'Amigável':
        return Colors.green;
      case 'Casual':
        return Colors.orange;
      case 'Formal':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Número de Contato', isRequired: true),
        const SizedBox(height: 8),
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            hintText: _selectedCommunicationType == 'WhatsApp'
                ? '+55 11 99999-9999'
                : '@nomedousuario',
            hintStyle: TextStyle(
              color: Colors.grey[400] ?? Colors.grey,
              fontSize: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300] ?? Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300] ?? Colors.grey),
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
              return 'Número de contato é obrigatório';
            }
            return null;
          },
        ),
      ],
    );
  }

  void _onSave() {
    if (_formKey.currentState!.validate()) {
      context.read<CommunicationBloc>().add(
            CommunicationCreateRequested(
              name: _nameController.text.trim(),
              phone: _phoneController.text.trim(),
              type: _selectedCommunicationType,
              theme: _selectedTheme,
              status: _isChannelActive ? 'Ativo' : 'Inativo',
            ),
          );
    }
  }
}