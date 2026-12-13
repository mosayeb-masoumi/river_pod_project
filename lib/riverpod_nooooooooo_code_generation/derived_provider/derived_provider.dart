
import 'package:flutter_riverpod/flutter_riverpod.dart';


// ساخت مقدار از Providerهای دیگر (Derived Provider با ref.watch)

final firstNameProvider = Provider<String>((ref) {
  return 'علی';
},);

final lastNameProvider = Provider<String>((ref) {
  return 'محمدی';
},);

final fullNameProvider = Provider<String>((ref) {
  // با ref.watch به دو پرووایدر دیگر گوش می‌دهد
    final firstName = ref.watch(firstNameProvider);
    final lastName = ref.watch(lastNameProvider);

    // خروجی جدید را ترکیب و تولید می‌کند
    return "$firstName $lastName";
},);