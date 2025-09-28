import 'package:equatable/equatable.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final int businessCount;
  final int channelsCount;
  final int activeChannelsCount;
  final String gptStatus;

  const HomeLoaded({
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

  HomeLoaded copyWith({
    int? businessCount,
    int? channelsCount,
    int? activeChannelsCount,
    String? gptStatus,
  }) {
    return HomeLoaded(
      businessCount: businessCount ?? this.businessCount,
      channelsCount: channelsCount ?? this.channelsCount,
      activeChannelsCount: activeChannelsCount ?? this.activeChannelsCount,
      gptStatus: gptStatus ?? this.gptStatus,
    );
  }
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}