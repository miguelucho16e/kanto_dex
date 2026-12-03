import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Desarrolladores')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'EQUIPO',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppTheme.secondaryYellow,
              ),
            ),
            const SizedBox(height: 10),
            const _DeveloperCard(
              name: 'Miguel Agelvis',
              idNumber: '32475420',
              role: 'Estudiante de Ingeniería',
              accentColor: AppTheme.primaryRed,
            ),
            const SizedBox(height: 10),
            const _DeveloperCard(
              name: 'David Gonzalez',
              idNumber: '31455753',
              role: 'Estudiante de Ingeniería',
              accentColor: AppTheme.accentTeal,
            ),
            const SizedBox(height: 20),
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
                    'ACERCA DE KANTODEX',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.secondaryYellow,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Aplicación móvil en Flutter conectada a PokéAPI para '
                    'consultar Pokémon, tipos y estadísticas base con una '
                    'interfaz minimalista.',
                    style: TextStyle(color: AppTheme.lightText),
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
  final Color accentColor;

  const _DeveloperCard({
    required this.name,
    required this.idNumber,
    required this.role,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.darkSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: accentColor,
            child: const Icon(Icons.person, size: 28, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.lightText,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'C.I.: $idNumber',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.secondaryYellow,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  role,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}