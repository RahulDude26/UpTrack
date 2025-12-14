import 'package:flutter/material.dart';
import 'package:UpTrack/pages/Diet%20&%20Recipes/recipe.dart';

class DietPage extends StatefulWidget {
  const DietPage({super.key});

  @override
  State<DietPage> createState() => _DietPageState();
}

class _DietPageState extends State<DietPage> {
  final List<String> filters = [
    "All",
    "High Protein",
    "Low Carb",
    "Quick Meals",
  ];

  final TextEditingController _searchController = TextEditingController();
  String searchQuery = "";

  final List<Recipe> recipes = [
    Recipe(
      title: "Grilled Chicken Salad",
      image: "assets/diet/chicken_salad.jpg",
      calories: 350,
      time: 20,
      protein: "35g",
      carbs: "15g",
      fat: "18g",
      tags: ["High Protein", "Low Carb"],
      ingredients: [
        "200g chicken breast",
        "2 cups mixed greens",
        "1/2 avocado, sliced",
        "10 cherry tomatoes",
        "1/4 cucumber, sliced",
        "2 tbsp olive oil",
        "1 tbsp lemon juice",
        "Salt & pepper"
      ],
      steps: [
        "Season chicken with salt, pepper & herbs.",
        "Grill 6–7 mins per side.",
        "Let it rest & slice.",
        "Arrange greens on a plate.",
        "Add chicken, avocado, tomatoes & cucumber.",
        "Drizzle olive oil & lemon juice.",
        "Season & serve."
      ],
      videoUrl: "https://drive.google.com/uc?export=download&id=1RsQg5S2vildsy3mL7vu2rwxPJFkFY1uf",
    ),
    Recipe(
      title: "Chicken & Sweet Potato",
      image: "assets/diet/chicken_sweet.jpg",
      calories: 420,
      time: 25,
      protein: "42g",
      carbs: "40g",
      fat: "10g",
      tags: ["High Protein"],
      ingredients: [
        "200g chicken breast",
        "1 medium sweet potato",
        "1 tbsp olive oil",
        "Salt & pepper",
      ],
      steps: [
        "Bake sweet potato for 20 mins.",
        "Grill or pan-fry chicken.",
        "Slice & serve together."
      ],
      videoUrl: "https://drive.google.com/uc?export=download&id=1jWMrYLfL7qFzfBFuQMLGBCvoQKDvZZt",
    ),
    Recipe(
      title: "Tuna Avocado Toast",
      image: "assets/diet/tuna_avocado.jpg",
      calories: 310,
      time: 10,
      protein: "28g",
      carbs: "22g",
      fat: "14g",
      tags: ["Quick Meals"],
      ingredients: [
        "1 can tuna",
        "1 avocado",
        "2 slices toast",
        "Salt, pepper, lemon"
      ],
      steps: [
        "Mash avocado.",
        "Mix tuna with lemon & pepper.",
        "Spread on toast."
      ],
      videoUrl: "https://www.youtube.com/watch?v=wq2wH7Gm4nw",
    ),
    Recipe(
      title: "Veggie Egg White Omelette",
      image: "assets/diet/egg_white.jpg",
      calories: 240,
      time: 12,
      protein: "30g",
      carbs: "8g",
      fat: "4g",
      tags: ["Low Carb", "Quick Meals"],
      ingredients: ["3 egg whites", "Spinach", "Bell peppers", "Salt & pepper"],
      steps: [
        "Whisk egg whites.",
        "Cook veggies.",
        "Pour egg whites & fold."
      ],
      videoUrl: "https://drive.google.com/uc?export=download&id=1qutrRpDMHwZnznWvKmbr26LsnI2IPXSX",
    ),
    Recipe(
      title: "Protein Overnight Oats",
      image: "assets/diet/overnight_oats.jpg",
      calories: 380,
      time: 5,
      protein: "32g",
      carbs: "48g",
      fat: "9g",
      tags: ["High Protein", "Quick Meals"],
      ingredients: [
        "1/2 cup oats",
        "1 scoop protein",
        "1 cup milk",
        "Berries"
      ],
      steps: ["Mix ingredients.", "Refrigerate overnight."],
      videoUrl: "https://drive.google.com/uc?export=download&id=1-XIR-GNG08S7gn1XEdBz1kq91hq_NH_y",
    ),
    Recipe(
      title: "Turkey Lettuce Wraps",
      image: "assets/diet/turkey_wraps.jpg",
      calories: 290,
      time: 15,
      protein: "34g",
      carbs: "10g",
      fat: "12g",
      tags: ["Low Carb"],
      ingredients: [
        "Minced turkey",
        "Lettuce leaves",
        "Soy sauce",
        "Garlic"
      ],
      steps: [
        "Cook minced turkey.",
        "Season with soy sauce.",
        "Serve in lettuce leaves."
      ],
      videoUrl: "https://www.youtube.com/watch?v=Y1cyaxZ8Vsg",
    ),
    Recipe(
      title: "Protein Smoothie Bowl",
      image: "assets/diet/smoothie_bowl.jpg",
      calories: 330,
      time: 7,
      protein: "30g",
      carbs: "35g",
      fat: "8g",
      tags: ["Quick Meals"],
      ingredients: [
        "1 banana",
        "1 scoop whey protein",
        "1/2 cup milk",
        "Berries"
      ],
      steps: ["Blend ingredients.", "Pour & add toppings."],
      videoUrl: "https://drive.google.com/uc?export=download&id=1K6D2CYhq5KbV6yLfb40vYkmwejSVxXjk",
    ),
  ];

  int selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    List<Recipe> filteredRecipes = recipes.where((r) {
      final matchesFilter = selectedFilter == 0 ||
          r.tags.contains(filters[selectedFilter]);

      final matchesSearch = r.title.toLowerCase().contains(searchQuery.toLowerCase());

      return matchesFilter && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xff0F0F0F),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    "Diet & Recipes",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Fuel your fitness journey",
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const SizedBox(height: 20),

                  // ---------------- SEARCH BAR ----------------
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xff1A1A1A),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: Colors.white60),
                        const SizedBox(width: 10),
                      Expanded(
                        child: Theme(
                          data: Theme.of(context).copyWith(
                            textSelectionTheme: const TextSelectionThemeData(
                              selectionHandleColor: Color(0xFFFF8A00),
                              selectionColor: Color(0x33FF8A00),
                              cursorColor: Color(0xFFFF8A00),
                            ),
                          ),
                          child: TextField(
                            controller: _searchController,
                            cursorColor: const Color(0xFFFF8A00),
                            onChanged: (value) {
                              setState(() => searchQuery = value);
                            },
                            style: const TextStyle(color: Colors.white),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Search recipes...",
                              hintStyle: TextStyle(color: Colors.white54),
                            ),
                          ),
                        ),
                      ),

                      if (_searchController.text.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() => searchQuery = "");
                            },
                            child: const Icon(Icons.close, color: Colors.white60),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  // FILTER CHIPS
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filters.length,
                      itemBuilder: (context, index) {
                        final active = selectedFilter == index;
                        return GestureDetector(
                          onTap: () => setState(() => selectedFilter = index),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: active ? const Color(0xFFFF8A00) : const Color(0xff1A1A1A),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              filters[index],
                              style: TextStyle(
                                color: active ? Colors.black : Colors.white70,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${filteredRecipes.length} recipes found",
                    style: const TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const SizedBox(height: 20),
                  // CARD LIST
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredRecipes.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    RecipeDetailPage(recipe: filteredRecipes[index]),
                              ),
                            );
                          },
                          child: _recipeCard(filteredRecipes[index]),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          addRecipeButton(),
        ],
      ),
    );
  }

  Widget addRecipeButton() {
    return Positioned(
      bottom: 20,
      right: 20,
      child: Container(
        height: 58,
        width: 58,
        decoration: const BoxDecoration(
          color: Color(0xFFFF8A00),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(Icons.add, size: 30, color: Colors.black),
          onPressed: () {},
        ),
      ),
    );
  }

  Widget _recipeCard(Recipe r) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xff1A1A1A),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recipe Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.asset(
              r.image,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 12),
          // Recipe Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              r.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Calories and Time Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.local_fire_department, color: Colors.orange, size: 20),
                const SizedBox(width: 4),
                Text("${r.calories} cal", style: const TextStyle(color: Colors.white70)),
                const SizedBox(width: 16),
                const Icon(Icons.timer, color: Colors.blue, size: 20),
                const SizedBox(width: 4),
                Text("${r.time} min", style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Protein, Carbs, Fat in boxes
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _nutrientBox("Protein", r.protein),
                const SizedBox(width: 40),
                _nutrientBox("Carbs", r.carbs),
                const SizedBox(width: 40),
                _nutrientBox("Fat", r.fat),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  // Nutrient Box with white border
  Widget _nutrientBox(String label, String value) {
    return Container(
      width: 70,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xff2A2A2A),
        borderRadius: BorderRadius.circular(8), // White border
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

/// RECIPE MODEL
class Recipe {
  final String title;
  final String image;
  final int calories;
  final int time;
  final String protein;
  final String carbs;
  final String fat;
  final List<String> tags;
  final List<String> ingredients;
  final List<String> steps;
  final String videoUrl;

  Recipe({
    required this.title,
    required this.image,
    required this.calories,
    required this.time,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.tags,
    required this.ingredients,
    required this.steps,
    required this.videoUrl,
  });
}
