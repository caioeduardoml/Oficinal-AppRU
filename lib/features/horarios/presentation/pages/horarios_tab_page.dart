import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';

class ScheduleClassItemMock {
  const ScheduleClassItemMock({
    required this.subjectName,
    required this.timeRange,
    required this.shiftPillText,
    required this.location,
    required this.professor,
    required this.classCode,
  });

  final String subjectName;
  final String timeRange;
  final String shiftPillText;
  final String location;
  final String professor;
  final String classCode;
}

class HorariosTabPage extends StatelessWidget {
  const HorariosTabPage({super.key});

  static const List<String> _weekDays = [
    'Seg',
    'Ter',
    'Qua',
    'Qui',
    'Sex',
    'Sáb',
  ];

  static const Map<int, List<ScheduleClassItemMock>> _scheduleByDay = {
    0: [
      ScheduleClassItemMock(
        subjectName: 'Arquitetura e Organização de Computadores',
        timeRange: '07:30 - 09:10',
        shiftPillText: 'Segunda-feira • Manhã',
        location: 'Bloco E - Sala E203',
        professor: 'Prof. Ricardo Almeida',
        classCode: 'ICS30 - S71',
      ),
      ScheduleClassItemMock(
        subjectName: 'Sistemas Operacionais',
        timeRange: '10:20 - 12:00',
        shiftPillText: 'Segunda-feira • Manhã',
        location: 'Bloco B - Lab B104',
        professor: 'Prof. Marcos Vinícius',
        classCode: 'ICS35 - S71',
      ),
    ],
    1: [
      ScheduleClassItemMock(
        subjectName: 'Engenharia de Software',
        timeRange: '08:20 - 10:00',
        shiftPillText: 'Terça-feira • Manhã',
        location: 'Bloco E - Sala E105',
        professor: 'Profa. Helena Costa',
        classCode: 'ICS41 - S73',
      ),
    ],
    2: [
      ScheduleClassItemMock(
        subjectName: 'Redes de Computadores',
        timeRange: '07:30 - 09:10',
        shiftPillText: 'Quarta-feira • Manhã',
        location: 'Bloco E - Lab E301',
        professor: 'Prof. Eduardo Santos',
        classCode: 'ICS44 - S71',
      ),
      ScheduleClassItemMock(
        subjectName: 'Banco de Dados',
        timeRange: '10:20 - 12:00',
        shiftPillText: 'Quarta-feira • Manhã',
        location: 'Bloco B - Lab B202',
        professor: 'Profa. Camila Nogueira',
        classCode: 'ICS38 - S71',
      ),
    ],
    3: [
      ScheduleClassItemMock(
        subjectName: 'Inteligência Artificial',
        timeRange: '13:50 - 15:30',
        shiftPillText: 'Quinta-feira • Tarde',
        location: 'Bloco E - Sala E208',
        professor: 'Prof. Fernando Oliveira',
        classCode: 'ICS52 - S71',
      ),
    ],
    4: [
      ScheduleClassItemMock(
        subjectName: 'Oficina de Integração 1',
        timeRange: '07:30 - 10:00',
        shiftPillText: 'Sexta-feira • Manhã',
        location: 'Bloco E - Lab E102',
        professor: 'Prof. Alexandre Ribas',
        classCode: 'OFI01 - S71',
      ),
      ScheduleClassItemMock(
        subjectName: 'Desenvolvimento para Dispositivos Móveis',
        timeRange: '10:20 - 12:00',
        shiftPillText: 'Sexta-feira • Manhã',
        location: 'Bloco B - Lab B106',
        professor: 'Prof. Lucas Ferreira',
        classCode: 'ICS60 - S71',
      ),
      ScheduleClassItemMock(
        subjectName: 'Segurança Computacional',
        timeRange: '13:50 - 15:30',
        shiftPillText: 'Sexta-feira • Tarde',
        location: 'Bloco E - Sala E204',
        professor: 'Prof. Roberto Mendes',
        classCode: 'ICS64 - S71',
      ),
    ],
    5: [],
  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _weekDays.length,
      initialIndex: 4,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.85),
              border: Border(
                bottom: BorderSide(
                  color: Colors.white.withValues(alpha: 0.08),
                  width: 1,
                ),
              ),
            ),
            child: TabBar(
              isScrollable: false,
              dividerColor: Colors.transparent,
              labelColor: AppColors.utfprYellow,
              unselectedLabelColor: AppColors.textSecondary,
              labelStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
              unselectedLabelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: const UnderlineTabIndicator(
                borderSide: BorderSide(
                  color: AppColors.utfprYellow,
                  width: 3.5,
                ),
                insets: EdgeInsets.symmetric(horizontal: 14),
              ),
              tabs: _weekDays.map((day) => Tab(text: day)).toList(),
            ),
          ),
          Expanded(
            child: TabBarView(
              children: List.generate(
                _weekDays.length,
                (dayIndex) {
                  final classes = _scheduleByDay[dayIndex] ?? const [];
                  if (classes.isEmpty) {
                    return const _EmptyDayScheduleWidget();
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                    itemCount: classes.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      return ScheduleClassCard(item: classes[index]);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ScheduleClassCard extends StatelessWidget {
  const ScheduleClassCard({
    super.key,
    required this.item,
  });

  final ScheduleClassItemMock item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.utfprYellow,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  item.subjectName,
                  style: const TextStyle(
                    color: AppColors.textOnYellow,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  item.classCode,
                  style: const TextStyle(
                    color: AppColors.textOnYellow,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.access_time_filled_rounded,
                    size: 18,
                    color: AppColors.textOnYellow,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.timeRange,
                    style: const TextStyle(
                      color: AppColors.textOnYellow,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.textOnYellow,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  item.shiftPillText,
                  style: const TextStyle(
                    color: AppColors.utfprYellow,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(
            color: Color(0x26000000),
            height: 1,
            thickness: 1,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(
                Icons.location_on_rounded,
                size: 18,
                color: AppColors.textOnYellow,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item.location,
                  style: const TextStyle(
                    color: AppColors.textOnYellow,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                Icons.person_rounded,
                size: 18,
                color: AppColors.textOnYellow,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item.professor,
                  style: const TextStyle(
                    color: AppColors.textOnYellow,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyDayScheduleWidget extends StatelessWidget {
  const _EmptyDayScheduleWidget();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.event_available_rounded,
              size: 48,
              color: AppColors.utfprYellow.withValues(alpha: 0.7),
            ),
            const SizedBox(height: 12),
            const Text(
              'Nenhuma aula cadastrada neste dia',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Aproveite para revisar conteúdos ou descansar.',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

