import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/recipe.dart';
import 'recipe_repository.dart';

class ApiRecipeRepository implements RecipeRepository {
  static const String _baseUrl = 'https://dummyjson.com';
  static const String _recipesPath = '/recipes';

  final http.Client _client;

  ApiRecipeRepository({http.Client? client})
    : _client = client ?? http.Client();

  static const List<Recipe> _armenianRecipes = [
    Recipe(
      id: 1001,
      name: 'Հարիսա',
      image:
          'https://gatapandok.am/wp-content/uploads/2023/06/safeimagekit-resized-img-3.png',
      rating: 4.9,
      prepTimeMinutes: 30,
      cookTimeMinutes: 180,
      cuisine: 'Հայկական',
      difficulty: 'Միջին',
      ingredients: [
        '500 գրամ ձավար',
        '1 կգ հավի կամ տավարի միս',
        '100 գրամ կարագ',
        'Աղ՝ ըստ ճաշակի',
      ],
      instructions: [
        'Ձավարը լավ լվանալ և թրջել ջրում 2-3 ժամ։',
        'Միսը եփել մինչև փափկելը և առանձնացնել ոսկորներից։',
        'Ձավարն ու միսը միասին եփել մարմանդ կրակով՝ պարբերաբար խառնելով մինչև համասեռ դառնալը։',
        'Մատուցել տաք վիճակում՝ վրան հալած կարագ լցնելով։',
      ],
    ),
    Recipe(
      id: 1002,
      name: 'Լահմաջո',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQwcuKROMLIEczYjQt5q3wI4d7YlDBYBEDRhGNux0PHDg&s=10',
      rating: 4.8,
      prepTimeMinutes: 25,
      cookTimeMinutes: 15,
      cuisine: 'Հայկական',
      difficulty: 'Հեշտ',
      ingredients: [
        '300 գրամ ալյուր',
        '250 գրամ տավարի աղացած միս',
        '2 հատ լոլիկ',
        '1 պճեղ սխտոր, կանաչի, համեմունքներ',
      ],
      instructions: [
        'Ալյուրից, ջրից և աղից հունցել բարակ խմոր և գրտնակել շրջանաձև։',
        'Աղացած միսը խառնել մանրացված լոլիկի, սխտորի և կանաչու հետ։',
        'Միջուկը բարակ շերտով քսել խմորի վրա։',
        'Թխել նախապես տաքացված ջեռոցում 220°C-ում 10-12 րոպե։',
      ],
    ),
    Recipe(
      id: 1003,
      name: 'Գաթա',
      image:
          'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=80',
      rating: 4.9,
      prepTimeMinutes: 40,
      cookTimeMinutes: 30,
      cuisine: 'Հայկական',
      difficulty: 'Միջին',
      ingredients: [
        '400 գրամ ալյուր',
        '200 գրամ կարագ',
        '200 գրամ մածուն',
        'Խորիզ՝ ալյուր, շաքարավազ, կարագ, վանիլին',
      ],
      instructions: [
        'Պատրաստել շերտավոր կամ մածունով փափուկ խմոր։',
        'Կարագը, շաքարավազն ու ալյուրը տրորել՝ ստանալով խորիզ։',
        'Խմորը բացել, լցնել խորիզը, փաթաթել և կտրատել։',
        'Վրան քսել ձվի դեղնուց և թխել 180°C-ում մինչև ոսկեգույն դառնալը։',
      ],
    ),
    Recipe(
      id: 1004,
      name: 'Սպաս',
      image:
          'https://images.unsplash.com/photo-1547592180-85f173990554?auto=format&fit=crop&w=800&q=80',
      rating: 4.7,
      prepTimeMinutes: 15,
      cookTimeMinutes: 35,
      cuisine: 'Հայկական',
      difficulty: 'Հեշտ',
      ingredients: [
        '500 գրամ մածուն',
        '100 գրամ ձավար',
        '1 հատ ձու',
        '1 ճաշի գդալ ալյուր, համեմ, կարագ',
      ],
      instructions: [
        'Ձավարը նախապես խաշել ջրում մինչև պատրաստ լինելը։',
        'Մածունը, ձուն և ալյուրը լավ հարել և ավելացնել ջուր։',
        'Դնել կրակին և անընդհատ խառնել մինչև եռալը, որպեսզի չկտրվի։',
        'Ավելացնել խաշած ձավարը, սոխառածն ու կտրատած համեմը։',
      ],
    ),
    Recipe(
      id: 1005,
      name: 'Բաստուրմա',
      image:
          'https://images.unsplash.com/photo-1529692236671-f1f6cf9683ba?auto=format&fit=crop&w=800&q=80',
      rating: 4.9,
      prepTimeMinutes: 60,
      cookTimeMinutes: 0,
      cuisine: 'Հայկական',
      difficulty: 'Դժվար',
      ingredients: [
        '1 կգ տավարի փափկամիս',
        'Խոշոր աղ',
        'Չաման, կարմիր պղպեղ, սխտոր',
      ],
      instructions: [
        'Միսը պատել աղով և թողնել սառը տեղում 5-7 օր՝ ավելորդ հեղուկը դուրս բերելու համար։',
        'Լվանալ աղից, չորացնել և դնել ծանրության տակ ևս 3 օր։',
        'Պատրաստել չամանի խյուսը համեմունքներով և սխտորով։',
        'Միսը պատել չամանով և կախել չորանալու 10-14 օր։',
      ],
    ),
  ];

  @override
  Future<List<Recipe>> getRecipes() async {
    final uri = Uri.parse('$_baseUrl$_recipesPath');

    try {
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        final rawList = decoded['recipes'] as List<dynamic>? ?? const [];
        final apiRecipes = rawList
            .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
            .toList();

        final allRecipes = [..._armenianRecipes, ...apiRecipes];
        return allRecipes;
      }

      if (response.statusCode == 404) {
        throw const RecipeException('Բաղադրատոմսը չի գտնվել');
      }

      throw const RecipeException('Սերվերի սխալ, փորձեք ավելի ուշ');
    } on SocketException {
      throw const RecipeException('Ստուգեք ինտերնետ կապը');
    } on TimeoutException {
      throw const RecipeException('Սերվերը չի պատասխանում');
    } on RecipeException {
      rethrow;
    } catch (_) {
      throw const RecipeException('Սերվերի սխալ, փորձեք ավելի ուշ');
    }
  }

  @override
  Future<List<Recipe>> fetchRecipes() => getRecipes();

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    final recipes = await getRecipes();
    return recipes.firstWhere(
      (recipe) => recipe.id == id,
      orElse: () => throw const RecipeException('Բաղադրատոմսը չի գտնվել'),
    );
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    final recipes = await getRecipes();
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) return recipes;

    return recipes
        .where(
          (recipe) =>
              recipe.name.toLowerCase().contains(normalizedQuery) ||
              recipe.cuisine.toLowerCase().contains(normalizedQuery),
        )
        .toList();
  }
}
