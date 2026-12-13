import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';

class StudentProfileMock {
  const StudentProfileMock({
    required this.fullName,
    required this.course,
    required this.period,
    required this.ra,
    required this.campus,
    required this.validity,
  });

  final String fullName;
  final String course;
  final String period;
  final String ra;
  final String campus;
  final String validity;
}

class AlunoTabPage extends StatelessWidget {
  const AlunoTabPage({super.key});

  static const StudentProfileMock _student = StudentProfileMock(
    fullName: 'GABRIEL HENRIQUE SILVA',
    course: 'Engenharia de Computação',
    period: '5º Período',
    ra: '2458910',
    campus: 'Câmpus Curitiba',
    validity: '12/2026',
  );

  void _showExpandedBarcode(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 32,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Código de Identificação (RA)',
                      style: TextStyle(
                        color: AppColors.textOnYellow,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(
                        Icons.close_rounded,
                        color: AppColors.textOnYellow,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const SizedBox(
                  height: 120,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: Barcode128Painter(seedCode: '245891088412'),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _student.ra,
                  style: const TextStyle(
                    color: AppColors.textOnYellow,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4.0,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const _RepublicCrestHeader(),
          const SizedBox(height: 20),
          const _StudentAvatarWidget(),
          const SizedBox(height: 18),
          Text(
            _student.fullName,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _student.course,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.utfprYellow,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          _StudentMetadataGrid(student: _student),
          const SizedBox(height: 24),
          _StudentBarcodeSection(
            ra: _student.ra,
            onExpandTap: () => _showExpandedBarcode(context),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _RepublicCrestHeader extends StatelessWidget {
  const _RepublicCrestHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
            border: Border.all(
              color: AppColors.utfprYellow.withValues(alpha: 0.45),
              width: 1.5,
            ),
          ),
          child: const CustomPaint(
            painter: _RepublicCoatOfArmsPainter(),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'MINISTÉRIO DA EDUCAÇÃO',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
      ],
    );
  }
}

class _RepublicCoatOfArmsPainter extends CustomPainter {
  const _RepublicCoatOfArmsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final double outerRadius = size.width * 0.34;

    final starPaint = Paint()
      ..color = AppColors.utfprYellow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    final shieldPaint = Paint()
      ..color = AppColors.statusBlue.withValues(alpha: 0.85)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, outerRadius, starPaint);
    canvas.drawCircle(center, outerRadius * 0.58, shieldPaint);
    canvas.drawCircle(center, outerRadius * 0.58, starPaint);

    canvas.drawLine(
      Offset(center.dx, center.dy - outerRadius * 1.15),
      Offset(center.dx, center.dy + outerRadius * 1.15),
      starPaint,
    );
    canvas.drawLine(
      Offset(center.dx - outerRadius * 1.15, center.dy),
      Offset(center.dx + outerRadius * 1.15, center.dy),
      starPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _StudentAvatarWidget extends StatelessWidget {
  const _StudentAvatarWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 122,
      height: 122,
      padding: const EdgeInsets.all(3.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.utfprYellow,
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const CircleAvatar(
        backgroundColor: AppColors.surfaceVariant,
        child: Icon(
          Icons.person_rounded,
          size: 72,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _StudentMetadataGrid extends StatelessWidget {
  const _StudentMetadataGrid({required this.student});

  final StudentProfileMock student;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.06),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _MetadataColumn(label: 'PERÍODO', value: student.period),
          _VerticalDivider(),
          _MetadataColumn(label: 'RA', value: student.ra),
          _VerticalDivider(),
          _MetadataColumn(label: 'CÂMPUS', value: student.campus),
        ],
      ),
    );
  }
}

class _MetadataColumn extends StatelessWidget {
  const _MetadataColumn({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      color: Colors.white.withValues(alpha: 0.1),
    );
  }
}

class _StudentBarcodeSection extends StatelessWidget {
  const _StudentBarcodeSection({
    required this.ra,
    required this.onExpandTap,
  });

  final String ra;
  final VoidCallback onExpandTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.centerRight,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 22, 68, 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(
                height: 82,
                width: double.infinity,
                child: CustomPaint(
                  painter: Barcode128Painter(seedCode: '245891088412'),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                ra,
                style: const TextStyle(
                  color: AppColors.textOnYellow,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 3.5,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 12,
          child: FloatingActionButton.small(
            heroTag: 'aluno_expand_barcode_fab',
            onPressed: onExpandTap,
            backgroundColor: AppColors.utfprYellow,
            foregroundColor: AppColors.textOnYellow,
            elevation: 4,
            tooltip: 'Expandir código de barras',
            child: const Icon(Icons.open_in_full_rounded, size: 20),
          ),
        ),
      ],
    );
  }
}

class Barcode128Painter extends CustomPainter {
  const Barcode128Painter({required this.seedCode});

  final String seedCode;

  static const List<int> _patternWeights = [
    2, 1, 1, 2, 3, 1, 1, 1, 2, 1, 3, 1, 1, 2, 1, 1, 2, 3, 1, 2,
    1, 1, 3, 1, 2, 1, 1, 2, 2, 1, 1, 3, 1, 1, 2, 1, 2, 1, 1, 2,
    3, 1, 1, 1, 2, 1, 2, 2, 1, 1, 3, 1, 2, 1, 1, 1, 2, 3, 1, 2,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final int totalUnits = _patternWeights.fold(0, (sum, item) => sum + item);
    final double unitWidth = size.width / totalUnits;

    double currentX = 0;
    for (int i = 0; i < _patternWeights.length; i++) {
      final double barWidth = _patternWeights[i] * unitWidth;
      if (i.isEven) {
        canvas.drawRect(
          Rect.fromLTWH(currentX, 0, barWidth, size.height),
          paint,
        );
      }
      currentX += barWidth;
    }
  }

  @override
  bool shouldRepaint(covariant Barcode128Painter oldDelegate) {
    return oldDelegate.seedCode != seedCode;
  }
}

