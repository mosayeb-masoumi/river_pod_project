
// لیست مخصوص تب اول

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/tabbar/tabbar_item.dart';



final firstTabNotifierProvider = AsyncNotifierProvider<FirstTabNotifier , List<TabBarItem>>(FirstTabNotifier.new);

class FirstTabNotifier  extends  AsyncNotifier<List<TabBarItem>> {
  @override
  Future<List<TabBarItem>> build() async {
    // شبیه‌سازی ۲ ثانیه لودینگ اولیه
    await Future.delayed(const Duration(seconds: 2));
    return List.generate(
        10, 
        (index) => TabBarItem(id: index + 1, title: 'آیتم ${index + 1} از تب اول'),
    );
  }

  Future<String> getItemDetail(int id) async {
    // در صورت نیاز به لاجیک بیزینس یا درخواست به سرور
    await Future.delayed(const Duration(milliseconds: 300));
    return 'this is item $id';
  }
}


final secondTabNotifier = AsyncNotifierProvider<SecondTabNotifier , List<TabBarItem>>(SecondTabNotifier.new);

class SecondTabNotifier extends AsyncNotifier<List<TabBarItem>>{
  @override
  Future<List<TabBarItem>> build() async {
    // شبیه‌سازی ۲ ثانیه لودینگ اولیه
    await Future.delayed(const Duration(seconds: 2));
    return List.generate(
        10,
        (index) => TabBarItem(id: index + 11, title: 'آیتم ${index + 1} از تب دوم'),
    );
  }

  Future<String> getItemDetails(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return 'this is item $id';
  }
  
}
    