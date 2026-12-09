import '../models/recipe.dart';
import 'recipe_repository.dart';

class FakeRecipeRepository implements RecipeRepository {
  static const _w = 'https://commons.wikimedia.org/wiki/Special:FilePath/';

  static const _recipes = <Recipe>[
    Recipe(
      id: 1,
      name: 'Տոլմա',
      image: '${_w}Dolma.jpg?width=600',
      rating: 4.9,
      prepTimeMinutes: 30,
      cookTimeMinutes: 40,
      cuisine: 'Հայկական',
      difficulty: 'Միջին',
      ingredients: [
        'Աղացած միս՝ 500 գ',
        'Խաղողի տերևներ՝ 30 հատ',
        'Բրինձ՝ 100 գ',
        'Սոխ՝ 2 հատ',
      ],
      instructions: [
        'Տերևները եփիր եռման ջրում 2 րոպե։',
        'Խառնիր միսը, բրինձը և սոխը։',
        'Միջուկը դիր տերևի մեջ և փաթաթիր։',
        'Շարիր կաթսայում և եփիր 40 րոպե։',
      ],
    ),
    Recipe(
      id: 2,
      name: 'Խորոված',
      image: '${_w}Khorovats.jpg?width=600',
      rating: 5.0,
      prepTimeMinutes: 30,
      cookTimeMinutes: 25,
      cuisine: 'Հայկական',
      difficulty: 'Հեշտ',
      ingredients: ['Խոզի միս՝ 1 կգ', 'Սոխ՝ 2 հատ', 'Աղ, պղպեղ'],
      instructions: [
        'Միսը կտրիր խոշոր կտորների։',
        'Խառնիր սոխի և համեմունքների հետ, թող մարինադվի։',
        'Շարիր շամփուրների վրա։',
        'Խորովիր ածուխի վրա մինչև ոսկեգույն դառնա։',
      ],
    ),
    Recipe(
      id: 3,
      name: 'Հարիսա',
      image: '${_w}Harissa_(Armenian_food).jpg?width=600',
      rating: 4.8,
      prepTimeMinutes: 20,
      cookTimeMinutes: 240,
      cuisine: 'Հայկական',
      difficulty: 'Բարդ',
      ingredients: ['Ցորեն՝ 1 բաժակ', 'Հավի միս՝ 700 գ', 'Կարագ՝ 100 գ', 'Աղ'],
      instructions: [
        'Ցորենը թրջիր գիշերը։',
        'Հավի մսի հետ եփիր 3–4 ժամ։',
        'Խառնիր մինչև միատարր դառնա։',
        'Մատուցիր հալած կարագով։',
      ],
    ),

    Recipe(
      id: 4,
      name: 'Լահմաջո',
      image: '${_w}Lahmajoun.jpg?width=600',
      rating: 4.5,
      prepTimeMinutes: 30,
      cookTimeMinutes: 10,
      cuisine: 'Հայկական',
      difficulty: 'Միջին',
      ingredients: [
        'Աղացած միս՝ 300 գ',
        'Լոլիկ՝ 2 հատ',
        'Կանաչ պղպեղ՝ 1 հատ',
        'Ալյուր, ջուր, աղ',
      ],
      instructions: [
        'Պատրաստիր բարակ խմոր և բացիր կլոր։',
        'Խառնիր միսը մանր կտրատած բանջարեղենի հետ։',
        'Միջուկը քսիր խմորին։',
        'Թխիր 10 րոպե տաք ջեռոցում։',
      ],
    ),
    Recipe(
      id: 5,
      name: 'Գաթա',
      image: '${_w}Gata_(Armenian_pastry).jpg?width=600',
      rating: 4.7,
      prepTimeMinutes: 30,
      cookTimeMinutes: 35,
      cuisine: 'Հայկական',
      difficulty: 'Միջին',
      ingredients: [
        'Ալյուր՝ 500 գ',
        'Կարագ՝ 200 գ',
        'Մածուն՝ 100 գ',
        'Շաքար՝ 150 գ',
        'Ձու՝ 1 հատ',
      ],
      instructions: [
        'Խառնիր կարագը, շաքարը և ալյուրը փշրանքի տեսքով։',
        'Պատրաստիր խմոր մածունով։',
        'Բացիր խմորը, միջուկը դիր և փաթաթիր։',
        'Քսիր դեղնուց և թխիր 180°-ում 35 րոպե։',
      ],
    ),
    Recipe(
      id: 6,
      name: 'Խաշ',
      image: '${_w}Khash.jpg?width=600',
      rating: 4.4,
      prepTimeMinutes: 20,
      cookTimeMinutes: 480,
      cuisine: 'Հայկական',
      difficulty: 'Բարդ',
      ingredients: ['Տավարի ոտք՝ 2 կգ', 'Սխտոր՝ 1 գլուխ', 'Աղ', 'Լավաշ'],
      instructions: [
        'Ոտքերը թրջիր սառը ջրում 10–12 ժամ։',
        'Եփիր թույլ կրակի վրա 6–8 ժամ։',
        'Վերջում աղ ավելացրու։',
        'Մատուցիր սխտորով և լավաշով։',
      ],
    ),
    Recipe(
      id: 7,
      name: 'Սպաս',
      image: '${_w}Spas_(soup).jpg?width=600',
      rating: 4.3,
      prepTimeMinutes: 15,
      cookTimeMinutes: 30,
      cuisine: 'Հայկական',
      difficulty: 'Հեշտ',
      ingredients: [
        'Մածուն՝ 500 գ',
        'Ցորեն՝ 100 գ',
        'Ձու՝ 1 հատ',
        'Մանանեխ կամ կանաչի',
      ],
      instructions: [
        'Ցորենը եփիր փափկելու չափ։',
        'Մածունը խառնիր ձվի և ալյուրի հետ։',
        'Ավելացրու ցորենը և եփիր դանդաղ՝ անընդհատ խառնելով։',
        'Վրան ավելացրու կանաչի։',
      ],
    ),
    Recipe(
      id: 8,
      name: 'Ժենգյալով հաց',
      image: '${_w}Zhingyalov_hats.jpg?width=600',
      rating: 4.6,
      prepTimeMinutes: 40,
      cookTimeMinutes: 20,
      cuisine: 'Հայկական',
      difficulty: 'Միջին',
      ingredients: [
        'Ալյուր՝ 400 գ',
        'Տարբեր կանաչիներ՝ 500 գ',
        'Սոխ՝ 1 հատ',
        'Ձեթ, աղ',
      ],
      instructions: [
        'Պատրաստիր բարակ խմոր։',
        'Կանաչին մանր կտրատիր և խառնիր սոխի հետ։',
        'Միջուկը դիր խմորի մեջ և փակիր։',
        'Տապակիր չոր թավայի վրա երկու կողմից։',
      ],
    ),
    Recipe(
      id: 9,
      name: 'Բասթուրմա',
      image: '${_w}Basturma.jpg?width=600',
      rating: 4.5,
      prepTimeMinutes: 30,
      cookTimeMinutes: 20160,
      cuisine: 'Հայկական',
      difficulty: 'Բարդ',
      ingredients: ['Տավարի միս՝ 1 կգ', 'Չաման', 'Սխտոր', 'Կարմիր պղպեղ, աղ'],
      instructions: [
        'Միսը աղիր և թող 3 օր։',
        'Լվա և չորացրու 1 շաբաթ։',
        'Պատրաստիր չամանի խառնուրդ և ծածկիր միսը։',
        'Չորացրու ևս 2 շաբաթ։',
      ],
    ),
    Recipe(
      id: 10,
      name: 'Փախլավա',
      image: '${_w}Baklava.jpg?width=600',
      rating: 4.7,
      prepTimeMinutes: 30,
      cookTimeMinutes: 45,
      cuisine: 'Հայկական',
      difficulty: 'Բարդ',
      ingredients: [
        'Բարակ խմոր՝ 500 գ',
        'Ընկույզ՝ 300 գ',
        'Կարագ՝ 200 գ',
        'Շաքարի օշարակ',
      ],
      instructions: [
        'Խմորի շերտերը քսիր հալած կարագով։',
        'Մեջտեղում դիր աղացած ընկույզ։',
        'Կտրիր շեղանկյուններով։',
        'Թխիր և վրան լցրու օշարակ։',
      ],
    ),
  ];

  @override
  Future<List<Recipe>> getRecipes() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _recipes;
  }

  @override
  Future<List<Recipe>> fetchRecipes() => getRecipes();

  @override
  Future<Recipe> fetchRecipeById(int id) async {
    final all = await fetchRecipes();
    return all.firstWhere((r) => r.id == id);
  }

  @override
  Future<List<Recipe>> searchRecipes(String query) async {
    final all = await fetchRecipes();
    final q = query.toLowerCase();
    return all.where((r) => r.name.toLowerCase().contains(q)).toList();
  }
}
