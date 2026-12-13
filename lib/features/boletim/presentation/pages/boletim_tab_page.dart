import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';

class BoletimMetricItem {
  const BoletimMetricItem({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}

class BoletimSubjectMock {
  const BoletimSubjectMock({
    required this.subjectName,
    required this.classCode,
    required this.statusLabel,
    required this.metrics,
  });

  final String subjectName;
  final String classCode;
  final String statusLabel;
  final List<BoletimMetricItem> metrics;
}

class BoletimTabPage extends StatelessWidget {
  const BoletimTabPage({super.key});

  static const List<BoletimSubjectMock> _subjects = [
    BoletimSubjectMock(
      subjectName: 'Oficina de Integração 1',
      classCode: 'OFI01 - S71',
      statusLabel: 'Cursando',
      metrics: [
        BoletimMetricItem(label: 'Suas faltas', value: '6'),
        BoletimMetricItem(label: 'Limite de faltas', value: '18'),
        BoletimMetricItem(label: 'Frequência atual', value: '91%'),
        BoletimMetricItem(label: 'Nota parcial', value: '8,5'),
      ],
    ),
    BoletimSubjectMock(
      subjectName: 'Desenvolvimento para Dispositivos Móveis',
      classCode: 'ICS60 - S71',
      statusLabel: 'Cursando',
      metrics: [
        BoletimMetricItem(label: 'Suas faltas', value: '2'),
        BoletimMetricItem(label: 'Limite de faltas', value: '15'),
        BoletimMetricItem(label: 'Frequência atual', value: '96%'),
        BoletimMetricItem(label: 'Nota parcial', value: '9,2'),
      ],
    ),
    BoletimSubjectMock(
      subjectName: 'Arquitetura e Organização de Computadores',
      classCode: 'ICS30 - S71',
      statusLabel: 'Cursando',
      metrics: [
        BoletimMetricItem(label: 'Suas faltas', value: '4'),
        BoletimMetricItem(label: 'Limite de faltas', value: '15'),
        BoletimMetricItem(label: 'Frequência atual', value: '93%'),
        BoletimMetricItem(label: 'Nota parcial', value: '7,8'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      itemCount: _subjects.length,
      separatorBuilder: (context, index) => const SizedBox(height: 18),
      itemBuilder: (context, index) {
        return BoletimSubjectSectionCard(subject: _subjects[index]);
      },
    );
  }
}

class BoletimSubjectSectionCard extends StatelessWidget {
  const BoletimSubjectSectionCard({
    super.key,
    required this.subject,
  });

  final BoletimSubjectMock subject;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: const BoxDecoration(
              color: AppColors.utfprYellow,
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    subject.subjectName,
                    style: const TextStyle(
                      color: AppColors.textOnYellow,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  subject.classCode,
                  style: const TextStyle(
                    color: AppColors.textOnYellow,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.statusBlue.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: AppColors.statusBlue,
                      width: 1.6,
                    ),
                  ),
                  child: Text(
                    subject.statusLabel,
                    style: const TextStyle(
                      color: AppColors.statusBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                ...List.generate(
                  subject.metrics.length,
                  (index) {
                    final metric = subject.metrics[index];
                    final isLast = index == subject.metrics.length - 1;
                    return Column(
                      children: [
                        _BoletimKeyValueRow(metric: metric),
                        if (!isLast)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Divider(
                              color: Colors.white.withValues(alpha: 0.06),
                              height: 1,
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BoletimKeyValueRow extends StatelessWidget {
  const _BoletimKeyValueRow({required this.metric});

  final BoletimMetricItem metric;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          metric.label,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.badgeBrown,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppColors.utfprYellow.withValues(alpha: 0.25),
            ),
          ),
          child: Text(
            metric.value,
            style: const TextStyle(
              color: AppColors.utfprYellow,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}

