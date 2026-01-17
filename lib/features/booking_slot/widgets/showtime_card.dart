import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_fonts.dart';

class ShowtimeCard extends StatelessWidget {
  final String time;
  final String hall;
  final int price;
  final int bonus;
  final bool isSelected;
  final VoidCallback onTap;

  const ShowtimeCard({
    super.key,
    required this.time,
    required this.hall,
    required this.price,
    required this.bonus,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 340,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  time,
                  style: AppFonts.poppinsMedium(
                    fontSize: 12,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  hall,
                  style: AppFonts.poppinsRegular(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 40),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.accentBlue
                        : AppColors.divider,
                    width: 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/seating.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.divider,
                        child: Center(
                          child: Icon(
                            Icons.event_seat,
                            size: 48,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            RichText(
              text: TextSpan(
                text: "From ",
                style: AppFonts.poppinsMedium(
                  fontSize: 12,
                  color: AppColors.primary,
                ),

                children: [
                  TextSpan(
                    text: "\$$price",
                    style: AppFonts.poppinsBold(
                      fontSize: 12,
                      color: AppColors.primary,
                    ),
                  ),

                  TextSpan(
                    text: " or ",
                    style: AppFonts.poppinsMedium(
                      fontSize: 12,
                      color: AppColors.primary,
                    ),
                  ),

                  TextSpan(
                    text: "\$$bonus bonus",
                    style: AppFonts.poppinsBold(
                      fontSize: 12,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
