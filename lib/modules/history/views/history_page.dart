import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:intl/intl.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/helpers/bottom_sheet_helper.dart';
import 'package:meet_dentist_app/modules/history/models/history_model.dart';
import 'package:meet_dentist_app/modules/history/view_models/history_view_model.dart';
import 'package:meet_dentist_app/widgets/custom_form_input.dart';
import 'package:meet_dentist_app/widgets/custom_image_network.dart';
import 'package:meet_dentist_app/widgets/custom_primary_button.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HistoryViewModel(),
      child: const HistoryView(),
    );
  }
}

class HistoryView extends StatelessWidget {
  const HistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HistoryViewModel>();
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.background,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(Sizes.s1),
          child: Divider(height: Sizes.s1),
        ),
        title: Row(
          children: [
            SizedBox(width: Sizes.s16),
            Text('History', style: theme.textTheme.titleMedium),
          ],
        ),
      ),
      body: viewModel.isLoading
          ? ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.s16,
                vertical: Sizes.s24,
              ),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Shimmer.fromColors(
                  baseColor: AppColors.outlineColor,
                  highlightColor: Colors.white,
                  child: Container(
                    height: Sizes.s80,
                    width: width,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.onBackground,
                      borderRadius: BorderRadius.circular(Sizes.s12),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: Sizes.s12),
            )
          : ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.s16,
                vertical: Sizes.s24,
              ),
              itemBuilder: (context, index) {
                var data = viewModel.historyList[index];

                return Container(
                  padding: EdgeInsets.all(Sizes.s12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onBackground,
                    borderRadius: BorderRadius.circular(Sizes.s12),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(Sizes.s12),
                        child: CustomImageNetwork(
                          path: data.doctorPhoto!,
                          height: Sizes.s60,
                          width: Sizes.s60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: Sizes.s12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateFormat(
                                "EEE, dd MMM yyyy",
                              ).format(data.datetime!),
                              style: theme.textTheme.labelMedium,
                            ),
                            Text(
                              DateFormat("hh:mm a").format(data.datetime!),
                              style: theme.textTheme.labelLarge,
                            ),
                            SizedBox(height: Sizes.s4),
                            Text(
                              data.doctorName ?? "-",
                              style: theme.textTheme.bodyMedium!.copyWith(
                                color: theme.colorScheme.inverseSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: Sizes.s12),
                      StatusCard(data: data),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: Sizes.s12),
              itemCount: viewModel.historyList.length,
            ),
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard({super.key, required this.data});

  final HistoryModel data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String? label;
    Color? color;
    switch (data.status) {
      case "pending":
        label = "Pending";
        color = AppColors.warningColor;
        break;
      case "canceled":
        label = "Canceled";
        color = AppColors.dangerColor;
        break;
      case "finished":
        label = "Finished";
        color = AppColors.successColor;
        break;
      default:
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: Sizes.s8,
            vertical: Sizes.s2,
          ),
          decoration: BoxDecoration(
            color: color!.withOpacity(0.1),
            borderRadius: BorderRadius.circular(Sizes.s24),
          ),
          child: Text(
            label!,
            style: theme.textTheme.bodyMedium!.copyWith(color: color),
          ),
        ),
        if (data.status == "finished") ...[
          SizedBox(height: Sizes.s12),
          SizedBox(
            height: Sizes.s24,
            child: ElevatedButton(
              onPressed: () => createReview(context, data),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                padding: EdgeInsets.symmetric(
                  horizontal: Sizes.s8,
                  vertical: Sizes.s4,
                ),
                alignment: Alignment.center,
              ),
              child: Text(
                "Create Review",
                style: theme.textTheme.bodyLarge!.copyWith(
                  color: AppColors.whiteColor,
                  fontSize: FontSizes.s8,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  void createReview(BuildContext context, HistoryModel data) {
    // We need to access the ViewModel of the parent.
    // Since we are inside a dialog/bottom sheet, context might not find the provider if it's not up the tree.
    // However, showBottomSheet usually puts the sheet in a separate route.
    // Provider might not be accessible directly unless passed or provided again.
    // A common pattern is to pass the ViewModel or use a callback.
    // Or we can rely on standard showModalBottomSheet which might access the parent context if `useRootNavigator` is false.
    // But BottomSheetHelper uses `Get.bottomSheet` originally? No, let's see BottomSheetHelper.
    // Assuming we replaced Get usage, but let's check.
    // For now, I'll assume we can pass the ViewModel or access it.
    // Actually, safest is to pass the viewModel.

    // Correction: `HistoryPage` wraps provider. But `StatusCard` is inside `HistoryPage`.
    // When we call `createReview`, we need `HistoryViewModel`.
    // We can get it from context BEFORE showing bottom sheet.
    final viewModel = context.read<HistoryViewModel>();
    final theme = Theme.of(context);

    var formKey = GlobalKey<FormState>();
    double rating = 0.0;
    var commentController = TextEditingController();

    BottomSheetHelper.showBottomSheet(
      context,
      child: StatefulBuilder(
        builder: (context, setState) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: Sizes.s16),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Create Review", style: theme.textTheme.titleLarge),
                  SizedBox(height: Sizes.s24),
                  StarRating(
                    color: AppColors.warning2Color,
                    size: Sizes.s30,
                    rating: rating,
                    onRatingChanged: (rate) {
                      setState(() {
                        rating = rate;
                      });
                    },
                    starCount: 5,
                    borderColor: AppColors.warning2Color,
                  ),
                  SizedBox(height: Sizes.s16),
                  CustomFormInput(
                    label: "Comment",
                    hintText: "Comment",
                    keyboardType: TextInputType.multiline,
                    maxLines: 3,
                    textInputAction: TextInputAction.done,
                    controller: commentController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter comment";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: Sizes.s16),
                  CustomPrimaryButton(
                    onPress: () {
                      if (formKey.currentState!.validate() && rating > 0) {
                        viewModel.createReview(
                          context, // Pass dialog context
                          rating,
                          commentController.text,
                          data.doctorId!,
                        );
                      }
                    },
                    text: "Create",
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
