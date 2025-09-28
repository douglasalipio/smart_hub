import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'communication_event.dart';
import 'communication_state.dart';

class CommunicationBloc extends Bloc<CommunicationEvent, CommunicationState> {
  CommunicationBloc() : super(const CommunicationInitial()) {
    on<CommunicationCreateRequested>(_onCreateRequested);
    on<CommunicationLoadRequested>(_onLoadRequested);
    on<CommunicationDeleteRequested>(_onDeleteRequested);
  }

  Future<void> _onCreateRequested(
    CommunicationCreateRequested event,
    Emitter<CommunicationState> emit,
  ) async {
    emit(const CommunicationLoading());

    try {
      // TODO: Implement actual communication creation with use case
      // Parameters available: event.name, event.phone, event.type, event.theme, event.status
      await Future.delayed(const Duration(milliseconds: 1000));

      // Mock success for now
      emit(CommunicationSuccess(
        message: 'Canal ${event.name} com tema ${event.theme} cadastrado com sucesso!',
      ));
    } catch (error) {
      emit(CommunicationError(message: error.toString()));
    }
  }

  Future<void> _onLoadRequested(
    CommunicationLoadRequested event,
    Emitter<CommunicationState> emit,
  ) async {
    emit(const CommunicationLoading());

    try {
      // TODO: Implement actual data fetching from use case
      await Future.delayed(const Duration(milliseconds: 500));

      emit(const CommunicationLoaded(communications: []));
    } catch (error) {
      emit(CommunicationError(message: error.toString()));
    }
  }

  Future<void> _onDeleteRequested(
    CommunicationDeleteRequested event,
    Emitter<CommunicationState> emit,
  ) async {
    emit(const CommunicationLoading());

    try {
      // TODO: Implement actual communication deletion with use case
      await Future.delayed(const Duration(milliseconds: 500));

      emit(const CommunicationSuccess(
        message: 'Comunicação excluída com sucesso!',
      ));
    } catch (error) {
      emit(CommunicationError(message: error.toString()));
    }
  }
}