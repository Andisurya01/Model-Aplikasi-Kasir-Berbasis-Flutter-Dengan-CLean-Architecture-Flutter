import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:project_skripsi/core/constant/crucial.dart';
import 'package:project_skripsi/core/constant/feedback.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/core/utils/api_failure.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/create_cash_transaction.dart';
import '../../domain/usecases/get_pending_transaction.dart';
import '../../domain/usecases/get_transaction_byId.dart';
import '../page/detail_payment.dart';
import '../widgets/payment_midtrans.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/transaction_item.dart';
import '../../domain/usecases/create_transaction.dart';

class TransactionController extends GetxController {
  TransactionController(
    this.createTransaction,
    this.getTransactionById,
    this.getPendingTransaction,
    this.createCashTransaction,
  );

  final CreateTransaction createTransaction;
  final CreateCashTransaction createCashTransaction;
  final GetTransactionById getTransactionById;
  final GetPendingTransaction getPendingTransaction;

  final transaction = Rxn<Transaction>();
  final pendingTransactions = <Transaction>[].obs;
  final transactionId = ''.obs;
  final cartItems = <TransactionItem>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();

  // Variable for transaction
  final amountPaid = 0.obs;
  int get total =>
      cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

  // Socket Service
  final socketService = SocketService();

  // Date Range
  final startDate = '2024-09-1'.obs;
  final endDate = '3000-01-29'.obs;
  final tesStartDate = DateTime.now().obs;
  final tesEndDate = DateTime.now().obs;
  final now = DateTime.now().obs;
  final DateFormat formatter = DateFormat('yyyy-MM-dd');

  //Pagination
  final currentPage = 1.obs;
  final itemsPerPage = 5.obs;
  int get totalPages => (pendingTransactions.length ~/ itemsPerPage.value) + 1;
  bool get hasNextPage => currentPage.value < totalPages;
  bool get hasPrevPage => currentPage.value > 1;

  @override
  void onInit() {
    super.onInit();
    fetchPendingTransaction();
    socketService.socket!.on("transaction:update", (data) {
      print("🎯 Transaction update : $data");
      Future.microtask(() {
        Get.snackbar("SOCKET", "Redirecting to detail payment...");
        Get.off(() => DetailPayment());
      });
      // fetchTransactionById(transactionId);
    });
    socketService.socket!.on("transaction cash:create", (data) {
      // print("AWWW Transaction create: ${data.total}");
      fetchPendingTransaction();
    });

    socketService.socket!.on("transaction:create", (data) {
      // print("AWWW Transaction create: ${data.total}");
      fetchPendingTransaction();
    });

    socketService.socket!.on("transaction:find", (data) {
      print("🎯 Transaction find: $data");
      // fetchTransactionById(data.toString());
    });
    print({totalPages, hasNextPage, hasPrevPage, pendingTransactions.length});
  }

  void clearTransaction() {
    amountPaid.value = 0;
    transactionId.value = '';
    transaction.value = null;
    // Clear cart items juga
    cartItems.clear();
  }

  void addToCart(TransactionItem item) {
    final index = cartItems.indexWhere((e) => e.productId == item.productId);
    if (index != -1) {
      final old = cartItems[index];
      cartItems[index] = TransactionItem(
        productId: old.productId,
        productName: old.productName,
        price: old.price,
        quantity: old.quantity + item.quantity,
        image: old.image,
      );
    } else {
      cartItems.add(item);
    }
  }

  void decreaseQuantity(String productId) {
    final index = cartItems.indexWhere((e) => e.productId == productId);
    if (index != -1) {
      final old = cartItems[index];
      if (old.quantity > 1) {
        cartItems[index] = TransactionItem(
          productId: old.productId,
          productName: old.productName,
          price: old.price,
          quantity: old.quantity - 1,
          image: old.image,
        );
      } else {
        cartItems.removeAt(index);
      }
    }
  }

  void increaseQuantity(String productId) {
    final index = cartItems.indexWhere((e) => e.productId == productId);
    if (index != -1) {
      final old = cartItems[index];
      cartItems[index] = TransactionItem(
        productId: old.productId,
        productName: old.productName,
        price: old.price,
        quantity: old.quantity + 1,
        image: old.image,
      );
    }
  }

  void removeFromCart(String productId) {
    cartItems.removeWhere((e) => e.productId == productId);
  }

  void nextPage() {
    if (hasNextPage) {
      currentPage.value++;
      fetchPendingTransaction();
    }
  }

  void prevPage() {
    if (hasPrevPage) {
      currentPage.value--;
      fetchPendingTransaction();
    }
  }

  int get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

  Future<void> resubmitTransaction(String resubmitId) async {
    isLoading.value = true;
    try {
      final response = await getTransactionById(resubmitId);
      print("Resubmit Transaction Data: ${response.payment?.redirectUrl}");
      final redirectUrl = response.payment?.redirectUrl;
      final id = response.payment?.transactionId;
      transactionId.value = id.toString();
      print(transactionId.value);
      if (redirectUrl != null) {
        cartItems.clear();
        Get.to(() => PaymentWebView(paymentUrl: redirectUrl));
      } else {
        print("No redirect URL found in response");
      }
    } catch (e) {
      print("Error creating transaction: ${e.toString()}");
      print("Error submitTransaction: $e");
      // Get.snackbar("Error", "Gagal membuat transaksi");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> cashTransaction() async {
    isLoading.value = true;
    try {
      final transaction = Transaction(
        paymentType: "CASH",
        discount: 0,
        amountPaid: amountPaid.value,
        items: cartItems,
      );

      // print("Request transaction (CASH):");
      // print("PaymentType: ${transaction.paymentType}");
      // print("AmountPaid: ${transaction.amountPaid}");
      // print("Discount: ${transaction.discount}");
      // print("TotalPrice: $totalPrice");
      // print("Items count: ${transaction.items.length}");
      // for (var i = 0; i < transaction.items.length; i++) {
      //   final item = transaction.items[i];
      //   print(
      //     "Item[$i]: productId=${item.productId}, name=${item.productName}, price=${item.price}, quantity=${item.quantity}, image=${item.image}",
      //   );
      // }

      final response = await createCashTransaction(transaction);
      print("Response: $response");
      final id = response.payment?.transactionId;
      transactionId.value = id.toString();
      print(transactionId.value);
      cartItems.clear();
      Get.snackbar("Sukses", "Transaksi berhasil dibuat");
      Get.to(() => DetailPayment());
    } on ApiFailure catch (e) {
      AppFeedback.showDialog(
        title: "Error ${e.statusCode ?? ""}",
        message: e.message,
      );
      errorMessage.value = e.message;
    } catch (e) {
      errorMessage.value = 'Terjadi kesalahan tidak terduga';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitTransaction() async {
    isLoading.value = true;
    try {
      print(AppCrucial.token);
      final transaction = Transaction(
        paymentType: "MIDTRANS",
        discount: 0,
        items: cartItems,
      );

      final response = await createTransaction(transaction);
      final redirectUrl = response.payment?.redirectUrl;
      final id = response.payment?.transactionId;
      transactionId.value = id.toString();
      print(transactionId.value);
      if (redirectUrl != null) {
        cartItems.clear();
        // Get.snackbar("Sukses", "Transaksi berhasil dibuat");
        Get.to(() => PaymentWebView(paymentUrl: redirectUrl));
      } else {
        print("No redirect URL found in response");
        // Get.snackbar("Error", "Tidak ada redirect URL dari Midtrans");
      }
    } catch (e) {
      print("Error creating transaction: ${e.toString()}");
      print("Error submitTransaction: $e");
      // Get.snackbar("Error", "Gagal membuat transaksi");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchTransactionById(String id) async {
    isLoading.value = true;
    try {
      final result = await getTransactionById(id);
      print(
        "Fetched transaction data: ${result.items.map((item) => item.price).toList()}",
      );
      transaction.value = result;
      print("Transaction ID: ${transaction.value}");
      transaction.value?.items.forEach((item) {
        print(
          "Item: ${item.productName}, Price: ${item.price}, Quantity: ${item.quantity}",
        );
      });
      print(transaction.value?.cashierName);
    } catch (e) {
      Get.snackbar("Error", "Gagal ambil transaksi");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchPendingTransaction() async {
    isLoading.value = true;
    print("Fetching pending transactions...");
    try {
      final result = await getPendingTransaction(
        formatter.format(tesStartDate.value) == formatter.format(now.value)
            ? startDate.value
            : formatter.format(tesStartDate.value),
        formatter.format(tesEndDate.value) == formatter.format(now.value)
            ? formatter.format(now.value)
            : formatter.format(tesEndDate.value),
        itemsPerPage.value,
        (currentPage.value - 1) * itemsPerPage.value,
      );
      print("Fetched ${result.length} pending transactions");

      pendingTransactions.assignAll(result);
    } on ApiFailure catch (e) {
      errorMessage.value = e.message;
      isLoading.value = false;
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    socketService.socket?.off("transaction:update");
    socketService.socket?.off("transaction:find");
    super.onClose();
  }
}
