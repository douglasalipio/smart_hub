import 'package:equatable/equatable.dart';

abstract class CommunicationState extends Equatable {
  const CommunicationState();

  @override
  List<Object?> get props => [];
}

class CommunicationInitial extends CommunicationState {
  const CommunicationInitial();
}

class CommunicationLoading extends CommunicationState {
  const CommunicationLoading();
}

class CommunicationSuccess extends CommunicationState {
  final String message;

  const CommunicationSuccess({required this.message});

  @override
  List<Object?> get props => [message];
}

class CommunicationError extends CommunicationState {
  final String message;

  const CommunicationError({required this.message});

  @override
  List<Object?> get props => [message];
}

class CommunicationLoaded extends CommunicationState {
  final List<dynamic> communications; // TODO: Replace with proper entity

  const CommunicationLoaded({required this.communications});

  @override
  List<Object?> get props => [communications];
}