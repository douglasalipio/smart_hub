import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../widgets/home_stats_card.dart';
import '../widgets/home_navigation_bar.dart';
import '../../../communication/presentation/pages/create_communication_page.dart';
import '../../../communication_theme/presentation/pages/communication_theme_page.dart';
import '../../../communication/presentation/bloc/communication_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc()..add(const HomeLoadRequested()),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            const SizedBox(height: 24),
            _buildSubtitle(),
            const SizedBox(height: 32),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildStatsCards(),
                    const SizedBox(height: 32),
                    const HomeNavigationBar(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      child: Row(
        children: [
          // Logo and Title
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.smart_toy_outlined,
                size: 28,
                color: Colors.grey[800],
              ),
              const SizedBox(width: 12),
              Text(
                'Intranet AutoAtendimento',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),

          const Spacer(),

          // Always show + button
          _buildMobileActions(context),
        ],
      ),
    );
  }

  Widget _buildMobileActions(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(
        Icons.add,
        color: Colors.grey[800],
      ),
      onSelected: (value) {
        switch (value) {
          case 'business':
            // TODO: Navigate to create business
            break;
          case 'channel':
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const CreateCommunicationPage(),
              ),
            );
            break;
          case 'features':
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => CommunicationBloc(),
                  child: const CommunicationThemePage(),
                ),
              ),
            );
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'business',
          child: ListTile(
            leading: Icon(Icons.business),
            title: Text('Novo Negócio'),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        const PopupMenuItem(
          value: 'channel',
          child: ListTile(
            leading: Icon(Icons.add),
            title: Text('Novo Canal'),
            contentPadding: EdgeInsets.zero,
          ),
        ),
        const PopupMenuItem(
          value: 'features',
          child: ListTile(
            leading: Icon(Icons.settings),
            title: Text('Funcionalidades'),
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  Widget _buildSubtitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'Sistema de gestão de negócios e canais de autoatendimento com integração GPT',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
            height: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildStatsCards() {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is HomeError) {
          return Center(
            child: Text(
              'Erro ao carregar dados: ${state.message}',
              style: const TextStyle(color: Colors.red),
            ),
          );
        }

        if (state is HomeLoaded) {
          return Row(
            children: [
              Expanded(
                child: HomeStatsCard(
                  title: 'Negócios',
                  value: '${state.businessCount}',
                  icon: Icons.business,
                  iconColor: Colors.blue,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: HomeStatsCard(
                  title: 'Canais',
                  value: '${state.channelsCount}',
                  icon: Icons.chat_bubble,
                  iconColor: Colors.green,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: HomeStatsCard(
                  title: 'Canais Ativos',
                  value: '${state.activeChannelsCount}',
                  icon: Icons.trending_up,
                  iconColor: Colors.purple,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: HomeStatsCard(
                  title: 'Status GPT',
                  value: state.gptStatus,
                  icon: Icons.settings,
                  iconColor: Colors.orange,
                  isStatus: true,
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}