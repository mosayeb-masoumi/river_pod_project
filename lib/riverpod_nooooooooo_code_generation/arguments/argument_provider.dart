
import 'package:flutter_riverpod/flutter_riverpod.dart';

final argumentProvider = NotifierProvider<ArgumentNotifier , Map<String , dynamic>>(ArgumentNotifier.new);

class ArgumentNotifier extends Notifier<Map<String , dynamic>> {
  @override
  Map<String, dynamic> build() {
    return {};
  }

// متدی برای مقداردهی اولیه از بیرون (مثلاً وقتی از آرگومان صفحه می‌گیریم)
   void setInitialData(Map<String, dynamic> initialData){
    state = Map<String , dynamic>.from(initialData);
   }

// متدی برای تغییر فیلدها و اطلاع‌رسانی به UI
   void updateData({String ? name , String? email , int? age}) {

    Map<String, dynamic> newData = {
      'name': name ?? state['name'],
      'email': email ?? state['email'],
      'age': age ?? state['age']
    };
    state = newData;

    // equal to down
    // state = {
    //   ...state,
    //   if (name != null) 'name': name,
    //   if (email != null) 'email': email,
    //   if (age != null) 'age': age,
    // };
   }
}