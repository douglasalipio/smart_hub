import 'package:flutter/material.dart';

class CommunicationSchedulePage extends StatefulWidget {
  const CommunicationSchedulePage({super.key});

  @override
  State<CommunicationSchedulePage> createState() => _CommunicationSchedulePageState();
}

class _CommunicationSchedulePageState extends State<CommunicationSchedulePage> {
  bool _is24Hours = false;
  final Map<String, bool> _activeDays = {
    'Segunda': true,
    'Terça': true,
    'Quarta': true,
    'Quinta': true,
    'Sexta': true,
    'Sábado': false,
    'Domingo': false,
  };

  TimeOfDay _startTime = const TimeOfDay(hour: 8, minute: 0);
  TimeOfDay _endTime = const TimeOfDay(hour: 18, minute: 0);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _build24HoursToggle(),
          const SizedBox(height: 24),
          if (!_is24Hours) ...[
            _buildTimeSection(),
            const SizedBox(height: 24),
            _buildDaysSection(),
          ],
          const SizedBox(height: 24),
          _buildTimezoneSection(),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _build24HoursToggle() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Switch(
            value: _is24Hours,
            onChanged: (value) {
              setState(() {
                _is24Hours = value;
              });
            },
            activeColor: Colors.black87,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Atendimento 24 horas',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  'Canal funcionará ininterruptamente',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Horário de Funcionamento',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildTimeField('Início', _startTime, (time) {
                setState(() {
                  _startTime = time;
                });
              }),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildTimeField('Fim', _endTime, (time) {
                setState(() {
                  _endTime = time;
                });
              }),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeField(String label, TimeOfDay time, Function(TimeOfDay) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            final selectedTime = await showTimePicker(
              context: context,
              initialTime: time,
            );
            if (selectedTime != null) {
              onChanged(selectedTime);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              children: [
                Icon(Icons.access_time, color: Colors.grey[600]),
                const SizedBox(width: 12),
                Text(
                  time.format(context),
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDaysSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Dias de Funcionamento',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            children: _activeDays.entries.map((entry) {
              return CheckboxListTile(
                title: Text(
                  entry.key,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
                value: entry.value,
                onChanged: (value) {
                  setState(() {
                    _activeDays[entry.key] = value!;
                  });
                },
                activeColor: Colors.black87,
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildTimezoneSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Fuso Horário',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonFormField<String>(
            value: 'America/Sao_Paulo',
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
            ),
            items: const [
              DropdownMenuItem(
                value: 'America/Sao_Paulo',
                child: Text('(UTC-3) São Paulo, Brasil'),
              ),
              DropdownMenuItem(
                value: 'America/New_York',
                child: Text('(UTC-5) Nova York, EUA'),
              ),
              DropdownMenuItem(
                value: 'Europe/London',
                child: Text('(UTC+0) Londres, Reino Unido'),
              ),
            ],
            onChanged: (value) {},
          ),
        ),
      ],
    );
  }
}