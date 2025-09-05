import 'package:get/get.dart';
import 'package:project_skripsi/core/services/socket_services.dart';
import 'package:project_skripsi/features/cashier/data/models/transaction_model.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_transaction_byId.dart';
import 'package:project_skripsi/features/cashier/presentation/page/detail_payment.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/payment_midtrans.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/transaction_item.dart';
import '../../domain/usecases/create_transaction.dart';

class TransactionController extends GetxController {
  TransactionController(this.createTransaction, this.getTransactionById);

  final CreateTransaction createTransaction;
  final GetTransactionById getTransactionById;

  final transaction = Rxn<Transaction>();
  final transactionId = ''.obs;
  final cartItems = <TransactionItem>[].obs;
  final isLoading = false.obs;

  final socketService = SocketService();

  @override
  void onInit() {
    super.onInit();
    socketService.socket!.on("transaction:update", (data) {
      print("🎯 Transaction update : $data");
      Future.microtask(() {
        Get.snackbar("SOCKET", "Redirecting to detail payment...");
        Get.off(() => DetailPayment());
      });

      // fetchTransactionById(transactionId);
    });
    socketService.socket!.on("transaction:create", (data) {
      print("AWWW Transaction create: ${data.total}");
      // fetchTransactionById(data.toString());
    });

    socketService.socket!.on("transaction:find", (data) {
      print("🎯 Transaction find: $data");
      // fetchTransactionById(data.toString());
    });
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

  int get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));

  Future<void> submitTransaction() async {
    isLoading.value = true;
    try {
      final transaction = Transaction(
        paymentType: "MIDTRANS",
        discount: 0,
        items: cartItems,
      );

      final response = await createTransaction(transaction);
      // print(response);
      print("FUCKING URL: ${response.payment?.redirectUrl}");

      print("Transaction created with ID: ${response.id}");
      final redirectUrl = response.payment?.redirectUrl;
      final id = response.payment?.transactionId;
      print("Transaction ID: $id");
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
      print("Fetched transaction data: ${result.items.map((item) => item.price).toList()}");
      transaction.value = result;
      print("Transaction ID: ${transaction.value}");
      transaction.value?.items.forEach((item) {
        print("Item: ${item.productName}, Price: ${item.price}, Quantity: ${item.quantity}");
      });
      print(transaction.value?.cashierName);
    } catch (e) {
      Get.snackbar("Error", "Gagal ambil transaksi");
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
