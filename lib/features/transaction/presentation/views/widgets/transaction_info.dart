import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:masroof/core/utils/app_colors.dart';
import 'package:masroof/core/utils/categories.dart';
import 'package:masroof/core/widgets/custom_divider.dart';
import 'package:masroof/features/transaction/domain/entities/tranaction_entity.dart';
import 'package:masroof/features/transaction/presentation/views/widgets/info_row.dart';

class TransactionInfo extends StatelessWidget {
  const TransactionInfo({
    super.key,
    required this.date,
    required this.type,
    required this.category,
  });
  final DateTime date;
  final TransactionType type;
  final Category category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(100),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withAlpha(180)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InfoRow(
            label: 'DATE',
            body: DateFormat('MMMM dd, yyyy - hh:mm a').format(date),
            // icon: Icon(Iconsax.calendar_1, color: Colors.orange, size: 18.h),
            icon: Image.asset('assets/icons/calendar.png', height: 18.h),
            color: Colors.orange.withAlpha(40),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            child: CustomHorizintalline(
              color: AppColors.secondaryColor.withAlpha(30),
            ),
          ),
          InfoRow(
            label: 'TYPE',
            body: '${type.name[0].toUpperCase()}${type.name.substring(1)}',
            icon: Padding(
              padding: EdgeInsets.all(2.5.h),
              child: SvgPicture.asset(
                type == TransactionType.income
                    ? 'assets/icons/income.svg'
                    : 'assets/icons/expense.svg',
                height: 12.h,
              ),
            ),

            color: type == TransactionType.income
                ? AppColors.incomeColor.withAlpha(40)
                : AppColors.expenseColor.withAlpha(40),
          ),
          // SizedBox(height: 14.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
            child: CustomHorizintalline(
              color: AppColors.secondaryColor.withAlpha(30),
            ),
          ),
          InfoRow(
            label: 'CATEGORY',
            body: category.name,
            icon: Image.asset('assets/icons/category.png', height: 18.h),
            color: Colors.blue.withAlpha(30),
          ),
        ],
      ),
    );
  }
}
