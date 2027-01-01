// Widget reusable: ilustrasi empty state dari ikon yang ditumpuk.
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class EmptyState extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String pesan;

  const EmptyState({
    super.key,
    required this.ikon,
    required this.judul,
    required this.pesan,
  });

  @override
  Widget build(BuildContext context) {
    const warna = AppColors.primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 170,
                      height: 150,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              color: warna.withValues(alpha: 0.10),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 105,
                            height: 105,
                            decoration: BoxDecoration(
                              color: warna.withValues(alpha: 0.18),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Icon(ikon, size: 60, color: warna),
                          const Positioned(
                            top: 6,
                            right: 18,
                            child: Icon(
                              Icons.star,
                              size: 28,
                              color: Colors.amber,
                            ),
                          ),
                          Positioned(
                            bottom: 12,
                            left: 14,
                            child: Icon(
                              Icons.local_movies,
                              size: 30,
                              color: warna.withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      ' ',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      judul,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text('', textAlign: TextAlign.center),
                    Text(
                      pesan,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.text),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
