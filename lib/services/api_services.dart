import 'package:food_delevery_app/models/posts_models.dart';
import 'package:http/http.dart' as http;

const String base = "https://dummyjson.com";

Future<List<Product>> getPosts() async {
  Uri url = Uri.parse("$base/products");

  try {
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = postModelFromJson(res.body);
      return data.products;
    } else {
      throw Exception("Failed to load products (Code: ${res.statusCode})");
    }
  } catch (e) {
    throw Exception("Error fetching products: $e");
  }
}
