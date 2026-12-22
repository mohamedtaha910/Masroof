import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:intl/intl.dart';
import 'package:masroof/core/utils/app_colors.dart';
import 'package:masroof/core/utils/categories.dart';
import 'package:masroof/features/transaction/domain/entities/tranaction_entity.dart';
import 'package:masroof/features/transaction/presentation/views/widgets/info_row.dart';
import 'package:masroof/features/transaction/presentation/views/widgets/transaction_details_body.dart';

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
          SizedBox(height: 14.h),
          CustomHorizintalline(color: AppColors.mutedColor.withAlpha(40)),
          SizedBox(height: 14.h),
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
            // icon: Image.asset(
            //   type == TransactionType.income
            //       ? 'assets/icons/income00.png'
            //       : 'assets/icons/expense2.png',
            //   height: 18.h,
            // ),
            color: type == TransactionType.income
                ? AppColors.incomeColor.withAlpha(40)
                : AppColors.expenseColor.withAlpha(40),
          ),
          SizedBox(height: 14.h),
         CustomHorizintalline(color: AppColors.mutedColor.withAlpha(40)),
          SizedBox(height: 14.h),
          InfoRow(
            label: 'CATEGORY',
            body: category.name,
            // icon: Icon(Iconsax.category, color: Colors.blue, size: 18.h),
            icon: Image.asset('assets/icons/category.png', height: 18.h),
            color: Colors.blue.withAlpha(40),
          ),
        ],
      ),
    );
  }
}

class CustomHorizintalline extends StatelessWidget {
  const CustomHorizintalline({
    super.key,
    this.color = Colors.white,
    this.height = 1,
  });
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: height.h,
        // width: 250.w,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}

class CustomVerticalline extends StatelessWidget {
  const CustomVerticalline({
    super.key,
    this.color = Colors.white,
    this.height = 10,
    this.width = 1.2,
  });
  final Color color;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: height.h,
        width: width.w,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(100),
        ),
      ),
    );
  }
}
