import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';

class FichaVirtualScreen extends StatelessWidget {
  const FichaVirtualScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: UtfprAppBar(showBackButton: true),
      body: UtfprPatternBackground(
        child: FichaVirtualTabPage(),
      ),
    );
  }
}

class FichaVirtualTabPage extends StatefulWidget {
  const FichaVirtualTabPage({super.key});

  @override
  State<FichaVirtualTabPage> createState() => _FichaVirtualTabPageState();
}

class _FichaVirtualTabPageState extends State<FichaVirtualTabPage> {
  int _ticketBalance = 12;
  int _tokenVersion = 1;

  void _openBuyTicketsModal() {
    showModalBottomSheet<int>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return _BuyTicketsBottomSheet(
          onConfirmPurchase: (quantity) {
            Navigator.of(sheetContext).pop(quantity);
          },
        );
      },
    ).then((purchasedQuantity) {
      if (purchasedQuantity != null && purchasedQuantity > 0 && mounted) {
        setState(() {
          _ticketBalance += purchasedQuantity;
          _tokenVersion++;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.utfprYellow,
            behavior: SnackBarBehavior.floating,
            content: Text(
              'Compra de $purchasedQuantity ficha(s) confirmada com sucesso!',
              style: const TextStyle(
                color: AppColors.textOnYellow,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        );
      }
    });
  }

  void _refreshQrToken() {
    setState(() {
      _tokenVersion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String tokenString =
        'UTFPR-RU-RA2458910-T$_tokenVersion-SALDO$_ticketBalance';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _TicketBalanceBannerCard(
            balance: _ticketBalance,
            onBuyTap: _openBuyTicketsModal,
          ),
          const SizedBox(height: 24),
          _QrCodeValidationCard(
            tokenData: tokenString,
            onRefreshToken: _refreshQrToken,
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'Apresente este código no leitor do RU. Válido para 1 refeição neste turno.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TicketBalanceBannerCard extends StatelessWidget {
  const _TicketBalanceBannerCard({
    required this.balance,
    required this.onBuyTap,
  });

  final int balance;
  final VoidCallback onBuyTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.utfprYellow,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.textOnYellow.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.restaurant_rounded,
                  color: AppColors.textOnYellow,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'RESTAURANTE UNIVERSITÁRIO',
                      style: TextStyle(
                        color: AppColors.textOnYellow,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Saldo de Fichas: $balance',
                      style: const TextStyle(
                        color: AppColors.textOnYellow,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onBuyTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.textOnYellow,
                foregroundColor: AppColors.textPrimary,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(
                Icons.add_card_rounded,
                color: AppColors.utfprYellow,
                size: 20,
              ),
              label: const Text(
                'Comprar Fichas',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QrCodeValidationCard extends StatelessWidget {
  const _QrCodeValidationCard({
    required this.tokenData,
    required this.onRefreshToken,
  });

  final String tokenData;
  final VoidCallback onRefreshToken;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.verified_user_rounded,
                    size: 18,
                    color: AppColors.textOnYellow,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'FICHA VIRTUAL ATIVA',
                    style: TextStyle(
                      color: AppColors.textOnYellow,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: onRefreshToken,
                tooltip: 'Atualizar código',
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.refresh_rounded,
                  color: AppColors.textOnYellow,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AspectRatio(
            aspectRatio: 1,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: CustomPaint(
                painter: QrCodeMatrixPainter(data: tokenData),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F2),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'RA: 2458910 • Turno Atual',
              style: TextStyle(
                color: AppColors.textOnYellow,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class QrCodeMatrixPainter extends CustomPainter {
  const QrCodeMatrixPainter({required this.data});

  final String data;

  static const int _gridSize = 25;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    final double cellSize = size.width / _gridSize;
    final int seed = data.codeUnits.fold(0, (acc, unit) => acc * 31 + unit);

    for (int row = 0; row < _gridSize; row++) {
      for (int col = 0; col < _gridSize; col++) {
        if (_isFinderPattern(row, col)) {
          if (_shouldFillFinderCell(row, col)) {
            canvas.drawRect(
              Rect.fromLTWH(
                col * cellSize,
                row * cellSize,
                cellSize + 0.4,
                cellSize + 0.4,
              ),
              paint,
            );
          }
          continue;
        }

        if (_isQuietSeparator(row, col)) {
          continue;
        }

        if (row == 6 || col == 6) {
          if ((row + col).isEven) {
            canvas.drawRect(
              Rect.fromLTWH(
                col * cellSize,
                row * cellSize,
                cellSize + 0.3,
                cellSize + 0.3,
              ),
              paint,
            );
          }
          continue;
        }

        final int hash = ((row * 37) ^ (col * 59) ^ seed) & 0x7FFFFFFF;
        if (hash % 11 < 5) {
          canvas.drawRect(
            Rect.fromLTWH(
              col * cellSize,
              row * cellSize,
              cellSize + 0.3,
              cellSize + 0.3,
            ),
            paint,
          );
        }
      }
    }
  }

  bool _isFinderPattern(int row, int col) {
    final bool topLeft = row < 7 && col < 7;
    final bool topRight = row < 7 && col >= _gridSize - 7;
    final bool bottomLeft = row >= _gridSize - 7 && col < 7;
    return topLeft || topRight || bottomLeft;
  }

  bool _isQuietSeparator(int row, int col) {
    final bool topLeftSep =
        (row == 7 && col <= 7) || (col == 7 && row <= 7);
    final bool topRightSep =
        (row == 7 && col >= _gridSize - 8) ||
        (col == _gridSize - 8 && row <= 7);
    final bool bottomLeftSep =
        (row == _gridSize - 8 && col <= 7) ||
        (col == 7 && row >= _gridSize - 8);
    return topLeftSep || topRightSep || bottomLeftSep;
  }

  bool _shouldFillFinderCell(int row, int col) {
    final int localRow = row >= _gridSize - 7 ? row - (_gridSize - 7) : row;
    final int localCol = col >= _gridSize - 7 ? col - (_gridSize - 7) : col;

    if (localRow == 0 ||
        localRow == 6 ||
        localCol == 0 ||
        localCol == 6) {
      return true;
    }
    if (localRow >= 2 &&
        localRow <= 4 &&
        localCol >= 2 &&
        localCol <= 4) {
      return true;
    }
    return false;
  }

  @override
  bool shouldRepaint(covariant QrCodeMatrixPainter oldDelegate) {
    return oldDelegate.data != data;
  }
}

class _BuyTicketsBottomSheet extends StatefulWidget {
  const _BuyTicketsBottomSheet({
    required this.onConfirmPurchase,
  });

  final ValueChanged<int> onConfirmPurchase;

  @override
  State<_BuyTicketsBottomSheet> createState() => _BuyTicketsBottomSheetState();
}

class _BuyTicketsBottomSheetState extends State<_BuyTicketsBottomSheet> {
  int _selectedQuantity = 5;
  static const double _unitPrice = 3.50;

  @override
  Widget build(BuildContext context) {
    final String formattedTotal =
        (_selectedQuantity * _unitPrice).toStringAsFixed(2).replaceAll('.', ',');

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Comprar Fichas do RU',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Selecione a quantidade de refeições para recarga via PIX (R\$ 3,50/un):',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.5,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [1, 5, 10, 20].map((qty) {
                final bool isSelected = _selectedQuantity == qty;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text('$qty un'),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: AppColors.utfprYellow,
                      backgroundColor: AppColors.surfaceVariant,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.textOnYellow
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                      onSelected: (_) {
                        setState(() {
                          _selectedQuantity = qty;
                        });
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => widget.onConfirmPurchase(_selectedQuantity),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.utfprYellow,
                foregroundColor: AppColors.textOnYellow,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                'Confirmar Recarga (R\$ $formattedTotal)',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
