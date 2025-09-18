import 'package:get/get.dart';
import 'package:rental_app/models/notification_model.dart';
import 'package:rental_app/web_services/notifications_services.dart';

class AdminNotificationsController extends GetxController {
  var isLoading = false.obs;
  var isFetchingMore = false.obs;
  final NotificationsServices _service = NotificationsServices();
  var isError = false.obs;
  var errorMessage = ''.obs;
  final RxList<NotificationsModel> notifications = <NotificationsModel>[].obs;

  int currentPage = 1;
  int totalPages = 1;
  final int limit = 10;

  @override
  void onInit() {
    super.onInit();
    getNotifications(initial: true);
  }

  Future getNotifications({bool initial = false}) async {
    if (initial) {
      currentPage = 1;
      notifications.clear();
    }
    if (currentPage > totalPages) return;

    try {
      if (initial) {
        isLoading(true);
      } else {
        isFetchingMore(true);
      }

      var result = await _service.getNotificationsAdmin(page: currentPage, limit: limit);
      
      if (result is Map) {
        List notificationsJson = result["notifications"] as List;
        totalPages = result["totalPages"] ?? 1;
        notifications.addAll(
          notificationsJson.map((json) => NotificationsModel.fromJson(json)).toList()
        );
        currentPage++;
      } else {
        isError.value = true;
        errorMessage.value = result.toString();
      }
    } catch (e) {
      isError.value = true;
      errorMessage.value = e.toString();
    } finally {
      isLoading(false);
      isFetchingMore(false);
    }
  }
}
