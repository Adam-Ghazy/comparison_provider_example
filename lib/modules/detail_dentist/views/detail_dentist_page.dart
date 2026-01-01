import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:meet_dentist_app/constants/colors_constant.dart';
import 'package:meet_dentist_app/constants/sizes_constant.dart';
import 'package:meet_dentist_app/helpers/bottom_sheet_helper.dart';
import 'package:meet_dentist_app/modules/detail_dentist/view_models/detail_dentist_view_model.dart';
import 'package:meet_dentist_app/widgets/custom_form_input.dart';
import 'package:meet_dentist_app/widgets/custom_image_network.dart';
import 'package:meet_dentist_app/widgets/custom_primary_button.dart';
import 'package:provider/provider.dart';

class DetailDentistPage extends StatelessWidget {
  static const routeName = '/detail-dentist';
  const DetailDentistPage({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DetailDentistViewModel(id),
      child: const DetailDentistView(),
    );
  }
}

class DetailDentistView extends StatelessWidget {
  const DetailDentistView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DetailDentistViewModel>();
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Dentist', style: theme.textTheme.titleMedium),
      ),
      bottomNavigationBar: viewModel.isLoading
          ? const SizedBox.shrink()
          : Container(
              color: theme.colorScheme.onBackground,
              padding: EdgeInsets.all(Sizes.s16),
              child: SafeArea(
                child: CustomPrimaryButton(
                  onPress: () => makeAppointment(context, viewModel),
                  text: "Make Appointment",
                ),
              ),
            ),
      body: viewModel.isLoading
          ? Center(
              child: CircularProgressIndicator(
                color: theme.colorScheme.primary,
              ),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: Sizes.s16,
                vertical: Sizes.s24,
              ),
              child: Column(
                children: [
                  if (viewModel.doctorDetail != null) ...[
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(Sizes.s12),
                                child: CustomImageNetwork(
                                  path: viewModel.doctorDetail!.photo!,
                                  height: Sizes.s260,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                left: 0,
                                child: Container(
                                  height: Sizes.s40,
                                  width: width,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        theme.colorScheme.background
                                            .withOpacity(0),
                                        theme.colorScheme.background
                                            .withOpacity(0.25),
                                        theme.colorScheme.background
                                            .withOpacity(0.75),
                                        theme.colorScheme.background,
                                        theme.colorScheme.background,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: Sizes.s12),
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: Sizes.s8,
                                      vertical: Sizes.s2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.successColor.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Sizes.s24,
                                      ),
                                    ),
                                    child: Text(
                                      "Open",
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(
                                            color: AppColors.successColor,
                                          ),
                                    ),
                                  ),
                                  SizedBox(width: Sizes.s8),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: Sizes.s2,
                                      horizontal: Sizes.s8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.greyColor.withOpacity(
                                        0.1,
                                      ),
                                      borderRadius: BorderRadius.circular(
                                        Sizes.s24,
                                      ),
                                    ),
                                    child: Text(
                                      "Full-Time",
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(color: AppColors.greyColor),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: Sizes.s12),
                              Text(
                                viewModel.doctorDetail!.name ?? "-",
                                style: theme.textTheme.titleLarge,
                              ),
                              SizedBox(height: Sizes.s8),
                              Text(
                                viewModel.doctorDetail!.specialization!.join(
                                  ", ",
                                ),
                                style: theme.textTheme.bodyMedium!.copyWith(
                                  color: theme.colorScheme.inverseSurface,
                                ),
                              ),
                              SizedBox(height: Sizes.s12),
                              InfoItem(
                                icon: IconlyBold.location,
                                label: "Address",
                                value: viewModel.doctorDetail!.address ?? "-",
                              ),
                              SizedBox(height: Sizes.s12),
                              InfoItem(
                                icon: IconlyBold.call,
                                label: "Phone Number",
                                value:
                                    viewModel.doctorDetail!.phoneNumber ?? "-",
                              ),
                              SizedBox(height: Sizes.s12),
                              InfoItem(
                                icon: IconlyBold.message,
                                label: "Email",
                                value: viewModel.doctorDetail!.email ?? "-",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Sizes.s16),
                    Container(
                      width: width,
                      padding: EdgeInsets.all(Sizes.s12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.onBackground.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(Sizes.s12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("About", style: theme.textTheme.labelLarge),
                          SizedBox(height: Sizes.s8),
                          Text(
                            viewModel.doctorDetail!.desc ?? "-",
                            style: theme.textTheme.bodyMedium!.copyWith(
                              color: theme.colorScheme.inverseSurface,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: Sizes.s16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(Sizes.s12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.onBackground.withOpacity(
                                0.5,
                              ),
                              borderRadius: BorderRadius.circular(Sizes.s12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Experience",
                                  style: theme.textTheme.labelLarge,
                                ),
                                SizedBox(height: Sizes.s8),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "${DateTime.now().year - viewModel.doctorDetail!.since!}",
                                      style: theme.textTheme.displayLarge,
                                    ),
                                    SizedBox(width: Sizes.s6),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          text: "Years of experience since ",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(
                                                color: theme
                                                    .colorScheme
                                                    .inverseSurface,
                                                fontSize: FontSizes.s9,
                                              ),
                                          children: [
                                            TextSpan(
                                              text: viewModel
                                                  .doctorDetail!
                                                  .since
                                                  .toString(),
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: FontSizes.s9,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: Sizes.s16),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.all(Sizes.s12),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.onBackground.withOpacity(
                                0.5,
                              ),
                              borderRadius: BorderRadius.circular(Sizes.s12),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Rating",
                                  style: theme.textTheme.labelLarge,
                                ),
                                SizedBox(height: Sizes.s8),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "${viewModel.reviewAverage.toStringAsFixed(1)}",
                                      style: theme.textTheme.displayLarge,
                                    ),
                                    SizedBox(width: Sizes.s2),
                                    Icon(
                                      IconlyBold.star,
                                      color: AppColors.warning2Color,
                                      size: Sizes.s28,
                                    ),
                                    SizedBox(width: Sizes.s6),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          text: "This rating is ",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(
                                                color: theme
                                                    .colorScheme
                                                    .inverseSurface,
                                                fontSize: FontSizes.s9,
                                              ),
                                          children: [
                                            TextSpan(
                                              text: viewModel.statusReview(
                                                viewModel.reviewAverage,
                                              ),
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: FontSizes.s9,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: Sizes.s16),
                    Container(
                      width: width,
                      padding: EdgeInsets.all(Sizes.s12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.onBackground.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(Sizes.s12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Reviews", style: theme.textTheme.labelLarge),
                          SizedBox(height: Sizes.s12),
                          viewModel.reviewList.isEmpty
                              ? const Center(child: Text("No Review Data"))
                              : ListView.separated(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    var data = viewModel.reviewList[index];
                                    return Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            Sizes.s40,
                                          ),
                                          child: CustomImageNetwork(
                                            path: data.userPhoto ?? "",
                                            height: Sizes.s36,
                                            width: Sizes.s36,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        SizedBox(width: Sizes.s12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data.userName ?? "-",
                                                style:
                                                    theme.textTheme.bodyLarge,
                                              ),
                                              SizedBox(height: Sizes.s2),
                                              Text(
                                                data.comment ?? "-",
                                                style: theme
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                      color: theme
                                                          .colorScheme
                                                          .inverseSurface,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(width: Sizes.s12),
                                        Row(
                                          children: [
                                            Text(
                                              "${data.rating!.toStringAsFixed(1)}",
                                              style: theme.textTheme.labelLarge,
                                            ),
                                            SizedBox(width: Sizes.s2),
                                            Icon(
                                              IconlyBold.star,
                                              color: AppColors.warning2Color,
                                              size: Sizes.s16,
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  },
                                  separatorBuilder: (context, index) => Divider(
                                    height: Sizes.s24,
                                    color: theme.colorScheme.inverseSurface
                                        .withOpacity(0.1),
                                  ),
                                  itemCount: viewModel.reviewList.length,
                                ),
                        ],
                      ),
                    ),
                    SizedBox(height: Sizes.s24),
                  ],
                ],
              ),
            ),
    );
  }

  void makeAppointment(BuildContext context, DetailDentistViewModel viewModel) {
    final theme = Theme.of(context);

    BottomSheetHelper.showBottomSheet(
      context,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Sizes.s16),
        child: Form(
          key: viewModel.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Make Appointment", style: theme.textTheme.titleLarge),
              SizedBox(height: Sizes.s24),
              CustomFormInput(
                label: "Choose Date",
                hintText: "Choose Date",
                keyboardType: TextInputType.none,
                textInputAction: TextInputAction.done,
                controller: viewModel.dateController,
                suffixIcon: Icon(
                  IconlyLight.calendar,
                  color: theme.colorScheme.inverseSurface,
                ),
                readOnly: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please choose date";
                  }
                  return null;
                },
                onTap: () {
                  viewModel.selectDate(context);
                },
              ),
              SizedBox(height: Sizes.s16),
              CustomFormInput(
                label: "Choose Time",
                hintText: "Choose Time",
                keyboardType: TextInputType.none,
                textInputAction: TextInputAction.done,
                controller: viewModel.timeController,
                suffixIcon: Icon(
                  IconlyLight.time_circle,
                  color: theme.colorScheme.inverseSurface,
                ),
                readOnly: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please choose time";
                  }
                  return null;
                },
                onTap: () {
                  viewModel.selectTime(context);
                },
              ),
              SizedBox(height: Sizes.s16),
              CustomPrimaryButton(
                onPress: () => viewModel.makeAppointment(context),
                text: "Make",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoItem extends StatelessWidget {
  const InfoItem({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: theme.colorScheme.inverseSurface,
              size: Sizes.s16,
            ),
            SizedBox(width: Sizes.s4),
            Text(
              label,
              style: theme.textTheme.bodyMedium!.copyWith(
                color: theme.colorScheme.inverseSurface,
              ),
            ),
          ],
        ),
        SizedBox(height: Sizes.s2),
        Text(value, style: theme.textTheme.bodyMedium!),
      ],
    );
  }
}
