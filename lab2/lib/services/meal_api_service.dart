import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(Uri.parse('$_baseUrl/$path'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load data (${response.statusCode})');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final list = data['categories'] as List;
    return list.map((json) => Category.fromJson(json)).toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final data = await _get('filter.php?c=$category');
    final list = data['meals'] as List? ?? [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('search.php?s=$query');
    final list = data['meals'] as List? ?? [];

    return list
        .where((json) => json['strCategory'] == category)
        .map((json) => Meal.fromJson(json))
        .toList();
  }

  Future<Recipe> fetchRecipe(String id) async {
    final data = await _get('lookup.php?i=$id');
    final list = data['meals'] as List;
    return Recipe.fromJson(list.first);
  }

  Future<Recipe> fetchRandomRecipe() async {
    final data = await _get('random.php');
    final list = data['meals'] as List;
    return Recipe.fromJson(list.first);
  }
}