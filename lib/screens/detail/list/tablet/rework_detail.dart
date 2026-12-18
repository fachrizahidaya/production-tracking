import 'package:flutter/material.dart';

class ReworkDetail extends StatelessWidget {
  final data;
  const ReworkDetail({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final reworkCategories = List<Map<String, dynamic>>.from(
      data['rework_categories'] ?? [],
    );

    final category = data['rework_categories']?[0]?['type']?.toString();

    String categoryLabel;

    if (category == 'toping') {
      categoryLabel = 'Toping / Perbaikan Warna';
    } else if (category != null &&
        category.toLowerCase().contains('perbaikan')) {
      categoryLabel = 'Perbaikan';
    } else {
      categoryLabel = category != null && category.isNotEmpty
          ? capitalizeWords(category.replaceAll('_', ' '))
          : 'Perbaikan';
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFE5E7EB),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.local_offer_outlined,
                    size: 16,
                    color: Color(0xFF737782),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'KATEGORI REWORK',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF737782),
                          letterSpacing: 0.3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        categoryLabel,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF111111),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          if (reworkCategories.isNotEmpty) ...[
            const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFE5E7EB),
            ),
            Column(
              children: [
                for (int i = 0; i < reworkCategories.length; i++)
                  _buildReworkCategoryItem(
                    reworkCategories[i],
                    isLast: i == reworkCategories.length - 1,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReworkCategoryItem(
    Map<String, dynamic> category, {
    required bool isLast,
  }) {
    final label = category['label']?.toString() ?? '';

    final methods = List<Map<String, dynamic>>.from(
      category['methods'] ?? [],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // JENIS REWORK
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF303038),
                ),
              ),

              // METHOD
              if (methods.isNotEmpty) ...[
                const SizedBox(height: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final method in methods)
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 10,
                          bottom: 2,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '•',
                              style: TextStyle(
                                fontSize: 16,
                                height: 1.3,
                                color: Color(0xFF565863),
                              ),
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                method['label']?.toString() ?? '',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF565863),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFFE5E7EB),
          ),
      ],
    );
  }

  String capitalizeWords(String text) {
    return text.toLowerCase().split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1);
    }).join(' ');
  }
}
