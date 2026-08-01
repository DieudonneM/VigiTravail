import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MonEspaceScreen extends StatefulWidget {
  const MonEspaceScreen({super.key});

  @override
  State<MonEspaceScreen> createState() => _MonEspaceScreenState();
}

class _MonEspaceScreenState extends State<MonEspaceScreen> {
  // Couleurs du thème
  static const Color primaryBlue = Color(0xFF134294);
  
  // Simulation de données locales (puisque la base de données n'est pas encore prête)
  final List<Map<String, dynamic>> _mockDenonciations = [
    {
      'employeur': 'Société Alpha Sarl',
      'typeIncident': 'Heures supplémentaires non payées',
      'createdAt': DateTime.now().subtract(const Duration(days: 2)),
      'serverStatus': 'analyse',
      'codeSuivi': 'VT-2026-X89',
      'isSynced': true,
    },
    {
      'employeur': 'Garage Central',
      'typeIncident': 'Conditions d\'hygiène déplorables',
      'createdAt': DateTime.now().subtract(const Duration(days: 5)),
      'serverStatus': 'nouvelle',
      'codeSuivi': 'VT-2026-B12',
      'isSynced': true,
    },
  ];

  String _formatServerStatus(String? status) {
    if (status == null || status.isEmpty) return 'Non soumis';
    const labels = {
      'nouvelle': 'Nouvelle',
      'analyse': 'En cours d\'analyse',
      'attente': 'En attente d\'infos',
      'resolue': 'Résolue',
      'classée': 'Classée sans suite',
    };
    return labels[status] ?? status;
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'nouvelle':
        return const Color(0xFF0E7490);
      case 'analyse':
        return const Color(0xFFCA8A04);
      case 'resolue':
        return const Color(0xFF166534);
      case 'attente':
        return const Color(0xFF94A3B8);
      case 'classée':
        return const Color(0xFF475569);
      default:
        return const Color(0xFF0E7490);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.delayed(const Duration(seconds: 1));
          setState(() {});
        },
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Mon Espace',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {},
                              child: const Text('Connexion', style: TextStyle(fontWeight: FontWeight.w700, color: primaryBlue)),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryBlue,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                elevation: 0,
                              ),
                              child: const Text('Inscription', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800)),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Gérez vos signalements et suivez leur progression.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final item = _mockDenonciations[index];
                  return _buildDenonciationCard(item);
                }, childCount: _mockDenonciations.length),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 80)),
          ],
        ),
      ),
    );
  }

  Widget _buildDenonciationCard(Map<String, dynamic> item) {
    final dateStr = DateFormat('dd/MM/yyyy HH:mm').format(item['createdAt']);
    final statusText = _formatServerStatus(item['serverStatus']);
    final statusColor = _getStatusColor(item['serverStatus']);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: const Color(0xFFE6EAF2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item['employeur'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _buildSyncBadge(item['isSynced']),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.category_outlined, size: 16, color: Color(0xFF0E7490)),
                const SizedBox(width: 4),
                Text(
                  item['typeIncident'],
                  style: const TextStyle(color: Color(0xFF475569), fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(dateStr, style: const TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withAlpha(25),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: statusColor.withAlpha(50)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.info_outline, size: 14, color: statusColor),
                  const SizedBox(width: 6),
                  Text(
                    'Statut: ',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: statusColor),
                  ),
                  Text(
                    statusText,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: statusColor),
                  ),
                ],
              ),
            ),
            if (item['codeSuivi'] != null) ...[
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Code de suivi',
                          style:
                              TextStyle(fontSize: 12, color: Colors.grey)),
                      Text(
                        item['codeSuivi'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0E7490),
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(0xFF0E7490),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSyncBadge(bool isSynced) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isSynced ? const Color(0xFFDCFCE7) : const Color(0xFFFEF9C3),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isSynced ? Icons.check_circle_outline : Icons.sync_problem,
            size: 14,
            color: isSynced ? const Color(0xFF166534) : const Color(0xFF854D0E),
          ),
          const SizedBox(width: 4),
          Text(
            isSynced ? 'Synchronisé' : 'En attente',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSynced ? const Color(0xFF166534) : const Color(0xFF854D0E),
            ),
          ),
        ],
      ),
    );
  }
}
