import 'package:get/get.dart';
import 'package:project_skripsi/features/cashier/domain/usecases/get_transaction_byId.dart';
import 'package:project_skripsi/features/cashier/presentation/widgets/payment_midtrans.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/transaction_item.dart';
import '../../domain/usecases/create_transaction.dart';

class TransactionController extends GetxController {
  TransactionController(this.createTransaction, this.getTransactionById);

  final CreateTransaction createTransaction;
  final GetTransactionByid getTransactionById;

  final transaction = Rxn<Transaction>();

  final cartItems = <TransactionItem>[].obs;
  final isLoading = false.obs;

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

      // print("Submitting transaction: ${transaction.items} items");

      final response = await createTransaction(transaction);
      // print(response);
      print("FUCKING URL: ${response.payment?.redirectUrl}");

      print("Transaction created with ID: ${response}");
      final redirectUrl = response.payment?.redirectUrl;

      if (redirectUrl != null) {
        cartItems.clear();
        Get.snackbar("Sukses", "Transaksi berhasil dibuat");
        Get.to(() => PaymentWebView(paymentUrl: redirectUrl));
      } else {
        print("No redirect URL found in response");
        Get.snackbar("Error", "Tidak ada redirect URL dari Midtrans");
      }
    } catch (e) {
      print("Error creating transaction: ${e.toString()}");
      print("Error submitTransaction: $e");
      Get.snackbar("Error", "Gagal membuat transaksi");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchTransactionById(String id) async {
    isLoading.value = true;
    try {
      final result = await getTransactionById(id);
      print(result.payment?.redirectUrl);
      transaction.value = result;
      print("Transaction fetched: ${result.id}");
    } catch (e) {
      print("Error fetching transaction: $e");
      Get.snackbar("Error", "Gagal ambil transaksi");
    } finally {
      isLoading.value = false;
    }
  }
}
