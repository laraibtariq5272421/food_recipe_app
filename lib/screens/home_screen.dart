import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import 'add_recipe_screen.dart';
import 'chatbot_screen.dart';
import 'recipe_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  final List<Recipe> allRecipes = [...recipes];

  void selectTab(int index) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      selectedIndex = index;
    });
  }

  void addRecipe(Recipe recipe) {
    setState(() {
      allRecipes.add(recipe);
    });
    selectTab(0);
  }

  Widget drawerItem(IconData icon, String title, VoidCallback action) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepOrange),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        action();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Recipe App'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search',
            onPressed: () {
              showSearch(
                context: context,
                delegate: RecipeSearch(allRecipes),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepOrange),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Food Recipe App',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            drawerItem(Icons.home, 'Home', () => selectTab(0)),
            drawerItem(Icons.add_circle, 'Add Recipe', () => selectTab(1)),
            drawerItem(Icons.smart_toy, 'Chatbot', () => selectTab(2)),
            drawerItem(Icons.info, 'About', () {
              showAboutDialog(
                context: context,
                applicationName: 'Food Recipe App',
                applicationVersion: '1.0.0',
              );
            }),
          ],
        ),
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: [
          RecipeGrid(items: allRecipes),
          AddRecipeScreen(
            key: ValueKey(allRecipes.length),
            onSave: addRecipe,
          ),
          ChatbotScreen(items: allRecipes),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: Colors.deepOrange,
        onTap: selectTab,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: 'Chatbot'),
        ],
      ),
    );
  }
}

class RecipeGrid extends StatelessWidget {
  final List<Recipe> items;

  const RecipeGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final recipe = items[index];
        return Card(
          elevation: 4,
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RecipeDetailScreen(recipe: recipe),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Image.asset(recipe.image, fit: BoxFit.cover),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    recipe.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class RecipeSearch extends SearchDelegate<Recipe?> {
  final List<Recipe> items;

  RecipeSearch(this.items);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return BackButton(onPressed: () => close(context, null));
  }

  @override
  Widget buildResults(BuildContext context) => matches();

  @override
  Widget buildSuggestions(BuildContext context) => matches();

  Widget matches() {
    final found = items
        .where((r) => r.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    if (found.isEmpty) {
      return const Center(child: Text('No recipe found'));
    }
    return RecipeGrid(items: found);
  }
}