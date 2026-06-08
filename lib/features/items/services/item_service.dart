import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../../network/api_end_points.dart';
import '../models/item_model.dart';

class ItemService {
  Future<List<ItemModel>> getItems() async {
    try {
      debugPrint("GET ITEMS URL : ${ApiEndpoints.items()}");

      final response = await http.get(ApiEndpoints.items());

      debugPrint("GET ITEMS STATUS : ${response.statusCode}");

      debugPrint("GET ITEMS RESPONSE : ${response.body}");

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        return data.map((e) => ItemModel.fromJson(e)).toList();
      }

      return [];
    } catch (e) {
      debugPrint("GET ITEMS ERROR : $e");
      return [];
    }
  }

  Future<bool> addItem(ItemModel item) async {
    try {
      debugPrint("ADD ITEM URL : ${ApiEndpoints.items()}");

      debugPrint("ADD ITEM REQUEST : ${jsonEncode(item.toJson())}");

      final response = await http.post(
        ApiEndpoints.items(),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(item.toJson()),
      );

      debugPrint("ADD ITEM STATUS : ${response.statusCode}");

      debugPrint("ADD ITEM RESPONSE : ${response.body}");

      return response.statusCode == 201;
    } catch (e) {
      debugPrint("ADD ITEM ERROR : $e");
      return false;
    }
  }

  Future<bool> deleteItem(int itemId) async {
    try {
      debugPrint("DELETE ITEM URL : ${ApiEndpoints.deleteItem(itemId)}");

      final response = await http.delete(ApiEndpoints.deleteItem(itemId));

      debugPrint("DELETE ITEM STATUS : ${response.statusCode}");

      debugPrint("DELETE ITEM RESPONSE : ${response.body}");

      return response.statusCode == 204 || response.statusCode == 200;
    } catch (e) {
      debugPrint("DELETE ITEM ERROR : $e");
      return false;
    }
  }
}
