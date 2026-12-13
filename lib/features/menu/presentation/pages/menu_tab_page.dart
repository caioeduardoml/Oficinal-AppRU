import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';
import 'package:app_ru_reverso/features/ru/presentation/pages/ficha_virtual_screen.dart';

class MenuOptionItemMock {
  const MenuOptionItemMock({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isHighlightedFeature = false,
    this.onTapType = MenuActionType.infoSnackBar,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool isHighlightedFeature;
  final MenuActionType onTapType;
}

enum MenuActionType {
  openFichaVirtual,
  infoSnackBar,
}

class MenuCategorySectionMock {
  const MenuCategorySectionMock({
    required this.categoryTitle,
    required this.options,
  });

  final String categoryTitle;
  final List<MenuOptionItemMock> options;
}

class MenuTabPage extends StatelessWidget {
  const MenuTabPage({super.key});

  static const List<MenuCategorySectionMock> _sections = [
    MenuCategorySectionMock(
      categoryTitle: 'RESTAURANTE UNIVERSITÁRIO',
      options: [
        MenuOptionItemMock(
          title: 'Ficha Virtual',
          subtitle: 'Compre e valide suas refeições',
          icon: Icons.qr_code_2_rounded,
          isHighlightedFeature: true,
          onTapType: MenuActionType.openFichaVirtual,
        ),
        MenuOptionItemMock(
          title: 'Cardápio da Semana',
          subtitle: 'Confira os pratos do almoço e jantar',
          icon: Icons.restaurant_menu_rounded,
        ),
      ],
    ),
    MenuCategorySectionMock(
      categoryTitle: 'ACADÊMICO',
      options: [
        MenuOptionItemMock(
          title: 'Histórico Escolar',
          subtitle: 'Consulte suas disciplinas concluídas e coeficiente',
          icon: Icons.school_rounded,
        ),
        MenuOptionItemMock(
          title: 'Calendário Acadêmico',
          subtitle: 'Datas de matrícula, recessos e feriados letivos',
          icon: Icons.calendar_month_rounded,
        ),
        MenuOptionItemMock(
          title: 'Biblioteca Universitária',
          subtitle: 'Acervo, empréstimos e renovações de livros',
          icon: Icons.menu_book_rounded,
        ),
      ],
    ),
    MenuCategorySectionMock(
      categoryTitle: 'INSTITUCIONAL',
      options: [
        MenuOptionItemMock(
          title: 'Mapa do Câmpus',
          subtitle: 'Localize blocos, laboratórios e setores',
          icon: Icons.map_rounded,
        ),
        MenuOptionItemMock(
          title: 'Configurações da Conta',
          subtitle: 'Preferências do aplicativo e encerrar sessão',
          icon: Icons.settings_rounded,
        ),
      ],
    ),
  ];

  void _handleOptionTap(BuildContext context, MenuOptionItemMock option) {
    if (option.onTapType == MenuActionType.openFichaVirtual) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const FichaVirtualScreen(),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.surfaceVariant,
        behavior: SnackBarBehavior.floating,
        content: Text(
          'Módulo "${option.title}" disponível apenas para visualização neste protótipo.',
          style: const TextStyle(color: AppColors.textPrimary),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      itemCount: _sections.length,
      separatorBuilder: (context, index) => const SizedBox(height: 22),
      itemBuilder: (context, sectionIndex) {
        final section = _sections[sectionIndex];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: _CategoryPillHeader(title: section.categoryTitle),
            ),
            const SizedBox(height: 12),
            ...List.generate(
              section.options.length,
              (optionIndex) {
                final option = section.options[optionIndex];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _UtfprMenuOptionTile(
                    option: option,
                    onTap: () => _handleOptionTap(context, option),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

class _CategoryPillHeader extends StatelessWidget {
  const _CategoryPillHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class _UtfprMenuOptionTile extends StatelessWidget {
  const _UtfprMenuOptionTile({
    required this.option,
    required this.onTap,
  });

  final MenuOptionItemMock option;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        splashColor: AppColors.utfprYellow.withValues(alpha: 0.14),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: option.isHighlightedFeature
                  ? AppColors.utfprYellow.withValues(alpha: 0.45)
                  : Colors.white.withValues(alpha: 0.05),
              width: option.isHighlightedFeature ? 1.3 : 1.0,
            ),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            leading: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.utfprYellow,
                shape: BoxShape.circle,
              ),
              child: Icon(
                option.icon,
                color: AppColors.textOnYellow,
                size: 24,
              ),
            ),
            title: Text(
              option.title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                option.subtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}

