import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';
import 'package:app_ru_reverso/features/aluno/presentation/pages/aluno_tab_page.dart';
import 'package:app_ru_reverso/features/boletim/presentation/pages/boletim_tab_page.dart';
import 'package:app_ru_reverso/features/horarios/presentation/pages/horarios_tab_page.dart';
import 'package:app_ru_reverso/features/menu/presentation/pages/menu_tab_page.dart';
import 'package:app_ru_reverso/features/ru/presentation/pages/ficha_virtual_screen.dart';
import 'package:app_ru_reverso/features/shell/presentation/widgets/utfpr_bottom_nav_bar.dart';

class MainShellPage extends StatefulWidget {
  const MainShellPage({super.key});

  @override
  State<MainShellPage> createState() => _MainShellPageState();
}

class _MainShellPageState extends State<MainShellPage> {
  int _currentIndex = 0;

  static const List<Widget> _tabs = [
    AlunoTabPage(),
    HorariosTabPage(),
    BoletimTabPage(),
    FichaVirtualTabPage(),
    MenuTabPage(),
  ];

  void _onTabSelected(int index) {
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: const UtfprAppBar(),
      body: UtfprPatternBackground(
        child: IndexedStack(
          index: _currentIndex,
          children: _tabs,
        ),
      ),
      bottomNavigationBar: UtfprBottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabSelected,
      ),
    );
  }
}
