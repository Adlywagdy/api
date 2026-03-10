import 'dart:developer';

import 'package:api/productmodel.dart';
import 'package:dio/dio.dart';

class APIservice {
  String baseUrl =
      "https://ecommerce-5rfssu72u-ahmed-allams-projects-14fb3aa3.vercel.app/";
  Future<List<ProductModel>> apiget() async {
    try {
      final Response response = await Dio().get("${baseUrl}products");
      log(response.data["data"]["products"].toString());
      var productslist = response.data["data"]["products"];
      log(productslist.toString());
      return ProductModel.convertAPiListtousermodellist(productslist);
    } on DioException catch (e) {
      log("service-DioException: ${e.message}");

      throw Exception(e.response?.data.toString() ?? e.message);
    } catch (e) {
      log("service-Exception: ${e.toString()}");
      throw Exception(e.toString());
    }
  }
}
