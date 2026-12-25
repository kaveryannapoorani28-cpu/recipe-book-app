
import 'package:flutter/material.dart';

void main() {
  runApp(const RecipeBookApp());
}

class Recipe {
  final String name;
  final String category;
  final String time;
  final String image;
  final List<String> ingredients;
  final List<String> steps;

  const Recipe({
    required this.name,
    required this.category,
    required this.time,
    required this.image,
    required this.ingredients,
    required this.steps,
  });
}

const List<Recipe> recipes = [
  Recipe(
    name: 'Idli',
    category: 'Breakfast',
    time: '20 min',
    image: 'https://images.unsplash.com/photo-1589301760014-d929f3979dbc?w=600',
    ingredients: ['Rice', 'Urad dal', 'Salt', 'Water'],
    steps: ['Soak rice and dal.', 'Grind into smooth batter.', 'Ferment overnight.', 'Steam in idli plates.'],
  ),
  Recipe(
    name: 'Dosa',
    category: 'Breakfast',
    time: '15 min',
    image: 'https://images.unsplash.com/photo-1668236543090-82eba5ee5976?w=600',
    ingredients: ['Dosa batter', 'Oil', 'Salt'],
    steps: ['Heat a dosa pan.', 'Spread batter thinly.', 'Add oil.', 'Cook until golden.'],
  ),
  Recipe(
    name: 'Pongal',
    category: 'Breakfast',
    time: '30 min',
    image: 'https://images.unsplash.com/photo-1630383249896-424e482df921?w=600',
    ingredients: ['Rice', 'Moong dal', 'Pepper', 'Cumin', 'Ghee'],
    steps: ['Cook rice and dal.', 'Heat ghee.', 'Add pepper and cumin.', 'Mix everything well.'],
  ),
  Recipe(
    name: 'Veg Rice',
    category: 'Lunch',
    time: '25 min',
    image: 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=600',
    ingredients: ['Rice', 'Carrot', 'Beans', 'Peas', 'Spices'],
    steps: ['Cook rice.', 'Saute vegetables.', 'Add spices.', 'Mix rice and vegetables.'],
  ),
  Recipe(
    name: 'Tomato Rice',
    category: 'Lunch',
    time: '20 min',
    image: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600',
    ingredients: ['Rice', 'Tomato', 'Onion', 'Chilli powder'],
    steps: ['Cook rice.', 'Saute onion and tomato.', 'Add spices.', 'Mix with rice.'],
  ),
  Recipe(
    name: 'Samosa',
    category: 'Snacks',
    time: '35 min',
    image: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=600',
    ingredients: ['Flour', 'Potato', 'Peas', 'Spices'],
    steps: ['Prepare dough.', 'Make potato filling.', 'Fill and fold samosas.', 'Deep fry until golden.'],
  ),
  Recipe(
    name: 'Vada',
    category: 'Snacks',
    time: '25 min',
    image: 'https://images.unsplash.com/photo-1601050690117-94f5f6fa8bd7?w=600',
    ingredients: ['Urad dal', 'Onion', 'Green chilli', 'Salt'],
    steps: ['Soak and grind dal.', 'Add chopped ingredients.', 'Shape into vadas.', 'Deep fry until crisp.'],
  ),
  Recipe(
    name: 'Laddu',
    category: 'Snacks',
    time: '30 min',
    image: 'https://images.unsplash.com/photo-1605197161470-5d6a9a3b1b9e?w=600',
    ingredients: ['Besan flour', 'Sugar', 'Ghee', 'Cardamom'],
    steps: ['Prepare boondi.', 'Make sugar syrup.', 'Mix with ghee and cardamom.', 'Shape into laddus.'],
  ),
];

class RecipeBookApp extends StatelessWidget {
  const RecipeBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Book',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8B4513)),
        scaffoldBackgroundColor: const Color(0xFFFFF8EF),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedTab = 0;
  String selectedCategory = 'All';
  final List<Recipe> favorites = [];

  List<Recipe> get filteredRecipes {
    if (selectedCategory == 'All') return recipes;
    return recipes.where((r) => r.category == selectedCategory).toList();
  }

  void toggleFavorite(Recipe recipe) {
    setState(() {
      if (favorites.contains(recipe)) {
        favorites.remove(recipe);
      } else {
        favorites.add(recipe);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isFavorites = selectedTab == 1;
    final shownRecipes = isFavorites
        ? favorites
        : filteredRecipes;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🍲 Recipe Book',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFFFE0B2),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isFavorites) ...[
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Discover Delicious Recipes!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: ['All', 'Breakfast', 'Lunch', 'Snacks'].map((category) {
                  final selected = selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      onSelected: (_) {
                        setState(() => selectedCategory = category);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ] else
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'My Favourite Recipes ❤️',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          Expanded(
            child: shownRecipes.isEmpty
                ? const Center(
                    child: Text(
                      'No favourites yet!\nAdd your favourite recipes ❤️',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 17),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.68,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: shownRecipes.length,
                    itemBuilder: (context, index) {
                      final recipe = shownRecipes[index];
                      return RecipeCard(
                        recipe: recipe,
                        isFavorite: favorites.contains(recipe),
                        onFavorite: () => toggleFavorite(recipe),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          setState(() => selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu),
            label: 'Recipes',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}

class RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => RecipeDetailScreen(recipe: recipe),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    recipe.image,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const ColoredBox(
                      color: Color(0xFFFFE0B2),
                      child: Icon(Icons.restaurant, size: 48),
                    ),
                  ),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: Colors.red,
                          size: 20,
                        ),
                        onPressed: onFavorite,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text('${recipe.category} • ${recipe.time}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
        backgroundColor: const Color(0xFFFFE0B2),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              recipe.image,
              height: 230,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox(
                height: 230,
                child: Icon(Icons.restaurant, size: 60),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            recipe.name,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text('⏱ Cooking Time: ${recipe.time}'),
          const SizedBox(height: 20),
          const Text(
            'Ingredients',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...recipe.ingredients.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text('• $item', style: const TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Preparation Steps',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...recipe.steps.asMap().entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                '${entry.key + 1}. ${entry.value}',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
