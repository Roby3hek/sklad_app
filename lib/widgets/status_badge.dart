import 'package:flutter/material.dart';
import '../models/product_status.dart';

class StatusBadge extends StatelessWidget {
  final ProductStatus status;
  final bool small;

  const StatusBadge({
    super.key,
    required this.status,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 12,
        vertical: small ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: status.color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: status.color,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            status.icon,
            size: small ? 12 : 16,
            color: status.color,
          ),
          if (!small) const SizedBox(width: 4),
          if (!small)
            Text(
              status.displayName,
              style: TextStyle(
                fontSize: small ? 10 : 14,
                fontWeight: FontWeight.w600,
                color: status.color,
              ),
            ),
        ],
      ),
    );
  }
}