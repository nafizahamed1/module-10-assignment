import 'dart:convert';

import 'package:flutter/material.dart';

import 'models/recipe.dart';
import 'data/recipe_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe List',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const RecipeScreen(),
    );
  }
}

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({super.key});

  List<Recipe> getRecipes() {
    final decodedData = jsonDecode(recipeJson);

    final List recipesJson = decodedData['recipes'];

    return recipesJson
        .map((recipe) => Recipe.fromJson(recipe))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final recipes = getRecipes();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Recipes'),
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: ListTile(
              leading: CircleAvatar(
                child: Text('${index + 1}'),
              ),
              title: Text(recipe.title),
              subtitle: Text(recipe.description),
            ),
          );
        },
      ),
    );
  }
}