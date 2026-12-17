import 'package:flutter/material.dart';
import 'package:textile_tracking/components/master/theme.dart';

class Header extends StatefulWidget {
  final isMobile;
  final isGreigeActive;
  final handleRefetch;
  final openFilter;
  final openDateFilterSheet;
  final isDateFiltered;

  const Header(
      {super.key,
      this.isMobile,
      this.isGreigeActive,
      this.handleRefetch,
      this.openFilter,
      this.isDateFiltered,
      this.openDateFilterSheet});

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  @override
  Widget build(BuildContext context) {
    if (!widget.isMobile) {
      return Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Perkembangan Proses Produksi',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: CustomTheme().fontWeight('bold'),
                      color: CustomTheme().colors('text-primary'),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _buildTabletActionButtons(),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              !widget.isGreigeActive
                  ? 'Status tahapan work order'
                  : 'Status tahapan order greige',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 14,
                color: CustomTheme().colors('text-secondary'),
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Perkembangan Proses Produksi',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: CustomTheme().fontWeight('bold'),
                  color: CustomTheme().colors('text-primary'),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                !widget.isGreigeActive
                    ? 'Status tahapan work order'
                    : 'Status tahapan order greige',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: CustomTheme().colors('text-secondary'),
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildHeaderIconButton(
                isMobile: true,
                onPressed: widget.openDateFilterSheet,
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const Icon(Icons.tune_outlined),
                    if (widget.isDateFiltered)
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: CustomTheme().buttonColor('danger'),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              _buildHeaderIconButton(
                isMobile: true,
                onPressed: widget.handleRefetch,
                icon: const Icon(Icons.refresh_outlined),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabletActionButtons() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 40,
          child: OutlinedButton.icon(
            onPressed: widget.openFilter,
            icon: const Icon(Icons.tune_outlined, size: 20),
            label: const Text('Filter', style: TextStyle(fontSize: 14)),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              side: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          height: 40,
          child: OutlinedButton.icon(
            onPressed: widget.handleRefetch,
            icon: const Icon(Icons.refresh_outlined, size: 20),
            label: const Text('Refresh', style: TextStyle(fontSize: 14)),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              side: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderIconButton({
    required Widget icon,
    required VoidCallback? onPressed,
    required bool isMobile,
  }) {
    return IconButton(
      onPressed: onPressed,
      icon: icon,
      iconSize: isMobile ? 20 : 24,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(
        minWidth: 32,
        minHeight: 32,
      ),
      visualDensity: VisualDensity.compact,
    );
  }
}
