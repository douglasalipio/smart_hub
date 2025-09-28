import 'package:equatable/equatable.dart';

abstract class CommunicationEvent extends Equatable {
  const CommunicationEvent();

  @override
  List<Object?> get props => [];
}

class CommunicationCreateRequested extends CommunicationEvent {
  final String name;
  final String phone;
  final String type;
  final String theme;
  final String status;

  const CommunicationCreateRequested({
    required this.name,
    required this.phone,
    required this.type,
    required this.theme,
    required this.status,
  });

  @override
  List<Object?> get props => [name, phone, type, theme, status];
}

class CommunicationLoadRequested extends CommunicationEvent {
  const CommunicationLoadRequested();
}

class CommunicationDeleteRequested extends CommunicationEvent {
  final String id;

  const CommunicationDeleteRequested({required this.id});

  @override
  List<Object?> get props => [id];
}