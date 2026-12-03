import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Desarrolladores y App')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'Equipo de Desarrollo',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.secondaryYellow,
              ),
            ),
            const SizedBox(height: 16),
            const _DeveloperCard(
              name: 'Miguel Agelvis',
              idNumber: '32475420',
              role: 'Estudiante de Ingeniería',
              avatarColor: AppTheme.primaryRed,
            ),
            const SizedBox(height: 12),
            const _DeveloperCard(
              name: 'David Gonzalez',
              idNumber: '31455753',
              role: 'Estudiante de Ingeniería',
              avatarColor: AppTheme.accentTeal,
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.darkSurface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Acerca de KantoDex',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.secondaryYellow,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Aplicación móvil desarrollada en Flutter conectada a PokéAPI '
                    'para consultar Pokémon, tipos y estadísticas base con una '
                    'interfaz limpia y directa.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeveloperCard extends StatelessWidget {
  final String name;
  final String idNumber;
  final String role;
  final Color avatarColor;

  const _DeveloperCard({
    required this.name,
    required this.idNumber,
    required this.role,
    required this.avatarColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: avatarColor,

            child: const Icon(Icons.person, size: 34, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.lightText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'C.I.: $idNumber',
                  style: const TextStyle(
                    color: AppTheme.secondaryYellow,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  role,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}