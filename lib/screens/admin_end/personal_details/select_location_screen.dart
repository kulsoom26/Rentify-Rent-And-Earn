import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rental_app/custom_widgets/custom_button.dart';
import 'package:rental_app/screens/admin_end/personal_details/controller/select_location_controller.dart';
import 'package:rental_app/utils/app_colors.dart';
import 'package:rental_app/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class SelectLocationScreen extends StatelessWidget {
  final SelectLocationController controller =
      Get.put(SelectLocationController());
  SelectLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: kPrimaryColor),
          );
        }
        return Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: controller.currentLocation.value,
                zoom: 14.0,
              ),
              onMapCreated: controller.onMapCreated,
              onTap: (LatLng location) {
                controller.selectLocation(location);
              },
              markers: {
                Marker(
                  markerId: const MarkerId('selected-location'),
                  position: controller.selectedLocation.value,
                ),
              },
            ),
            Positioned(
              top: getHeight(62),
              left: getWidth(16),
              right: getWidth(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    controller: controller.searchController,
                    style: AppStyles.blackTextStyle().copyWith(
                      fontSize: 16.sp,
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && value.length > 3) {
                        controller.fetchSuggestions(value);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Search location here',
                      filled: true,
                      fillColor: kGreyShade8Color,
                      hintStyle: AppStyles.greyTextStyle().copyWith(
                        color: kGreyShade7Color.withOpacity(0.7),
                        fontSize: 15.sp,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: kBlackColor.withOpacity(0.2),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: kBlackColor.withOpacity(0.2),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: kBlackColor.withOpacity(0.2),
                        ),
                      ),
                      prefixIcon: Icon(
                        Icons.search,
                        color: kGreyShade7Color.withOpacity(0.7),
                      ),
                    ),
                  ),
                  Obx(() {
                    if (controller.showSuggestionList.isFalse) {
                      return const SizedBox.shrink();
                    }
                    if (controller.isSearchLocation.value) {
                      return Padding(
                        padding: EdgeInsets.only(top: getHeight(8.0)),
                        child: Container(
                          width: MediaQuery.sizeOf(context).width,
                          decoration: BoxDecoration(
                            color: kGreyShade8Color,
                            borderRadius: BorderRadius.circular(
                              10,
                            ),
                          ),
                          padding:
                              EdgeInsets.symmetric(vertical: getHeight(8.0)),
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                      );
                    }
                    if (controller.suggestionList.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.only(top: getHeight(8.0)),
                        child: Container(
                          width: MediaQuery.sizeOf(context).width,
                          decoration: BoxDecoration(
                            color: kGreyShade8Color,
                            borderRadius: BorderRadius.circular(
                              10,
                            ),
                          ),
                          child: const ListTile(
                            title: Text(
                              "No location found",
                            ),
                          ),
                        ),
                      );
                    }
                    return Padding(
                      padding: EdgeInsets.only(top: getHeight(8.0)),
                      child: Container(
                        constraints: BoxConstraints(
                          maxHeight: getHeight(300),
                        ),
                        decoration: BoxDecoration(
                          color: kGreyShade8Color,
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                        ),
                        child: ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            itemCount: controller.suggestionList.length,
                            itemBuilder: (context, index) {
                              return ListTile(
                                onTap: () {
                                  controller.onSetLocation(
                                      controller.suggestionList[index]);
                                  controller.removeFocus(context);
                                },
                                title: Text(
                                  controller.suggestionList[index],
                                ),
                              );
                            }),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Positioned(
              bottom: getHeight(34),
              left: getWidth(24),
              right: getWidth(24),
              child: CustomButton(
                title: 'Confirm',
                onTap: () {
                  if (controller.selectedLoc.value.isNotEmpty) {
                    Get.back(result: controller.selectedLoc.value);
                  } else {
                    Get.snackbar('Error', 'Please select a location.');
                  }
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
