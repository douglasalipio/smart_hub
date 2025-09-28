import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

class HomeLoadRequested extends HomeEvent {
  const HomeLoadRequested();
}

class HomeRefreshRequested extends HomeEvent {
  const HomeRefreshRequested();
}

class HomeStatsUpdated extends HomeEvent {
  final int businessCount;
  final int channelsCount;
  final int activeChannelsCount;
  final String gptStatus;

  const HomeStatsUpdated({
    required this.businessCount,
    required this.channelsCount,
    required this.activeChannelsCount,
    required this.gptStatus,
  });

  @override
  List<Object?> get props => [
        businessCount,
        channelsCount,
        activeChannelsCount,
        gptStatus,
      ];
}