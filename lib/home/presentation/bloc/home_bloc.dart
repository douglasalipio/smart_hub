import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<HomeLoadRequested>(_onLoadRequested);
    on<HomeRefreshRequested>(_onRefreshRequested);
    on<HomeStatsUpdated>(_onStatsUpdated);
  }

  Future<void> _onLoadRequested(
    HomeLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    try {
      // TODO: Implement actual data fetching from use cases
      // For now, using mock data
      await Future.delayed(const Duration(milliseconds: 500));

      emit(const HomeLoaded(
        businessCount: 0,
        channelsCount: 0,
        activeChannelsCount: 0,
        gptStatus: 'Aguardando',
      ));
    } catch (error) {
      emit(HomeError(message: error.toString()));
    }
  }

  Future<void> _onRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    // Keep current state while refreshing
    final currentState = state;
    if (currentState is HomeLoaded) {
      try {
        // TODO: Implement actual data fetching from use cases
        await Future.delayed(const Duration(milliseconds: 300));

        // For now, emit the same data
        emit(currentState);
      } catch (error) {
        emit(HomeError(message: error.toString()));
      }
    } else {
      // If not loaded, perform full load
      add(const HomeLoadRequested());
    }
  }

  void _onStatsUpdated(
    HomeStatsUpdated event,
    Emitter<HomeState> emit,
  ) {
    emit(HomeLoaded(
      businessCount: event.businessCount,
      channelsCount: event.channelsCount,
      activeChannelsCount: event.activeChannelsCount,
      gptStatus: event.gptStatus,
    ));
  }
}