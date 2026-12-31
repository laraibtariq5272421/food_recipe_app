import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';

class AddRecipeScreen extends StatefulWidget {
  final ValueChanged<Recipe> onSave;

  const AddRecipeScreen({super.key, required this.onSave});

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final time = TextEditingController();
  final ingredients = TextEditingController();
  final steps = TextEditingController();
  String image = recipes.first.image;

  @override
  void dispose() {
    name.dispose();
    time.dispose();
    ingredients.dispose();
    steps.dispose();
    super.dispose();
  }

  List<String> lines(String text) {
    return text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }

  Widget field(TextEditingController controller, String label, int maxLines) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        minLines: 1,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please fill this field';
          }
          return null;
        },
      ),
    );
  }

  void save() {
    if (!formKey.currentState!.validate()) return;

    widget.onSave(
      Recipe(
        name: name.text.trim(),
        image: image,
        time: time.text.trim(),
        ingredients: lines(ingredients.text),
        steps: lines(steps.text),
      ),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Recipe added')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            field(name, 'Recipe name', 1),
            field(time, 'Cooking time (e.g. 30 min)', 1),
            field(ingredients, 'Ingredients (one per line)', 6),
            field(steps, 'Steps (one per line)', 8),
            DropdownButtonFormField<String>(
              initialValue: image,
              decoration: const InputDecoration(
                labelText: 'Choose a photo',
                border: OutlineInputBorder(),
              ),
              items: [
                for (final recipe in recipes)
                  DropdownMenuItem(
                    value: recipe.image,
                    child: Text('${recipe.name} photo'),
                  ),
              ],
              onChanged: (value) => image = value!,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: save,
              icon: const Icon(Icons.save),
              label: const Text('Save Recipe'),
            ),
          ],
        ),
      ),
    );
  }
}
