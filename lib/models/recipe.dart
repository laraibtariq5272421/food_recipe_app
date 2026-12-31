class Recipe {
  final String name;
  final String image;
  final String time;
  final List<String> ingredients;
  final List<String> steps;

  const Recipe({
    required this.name,
    required this.image,
    required this.time,
    required this.ingredients,
    required this.steps,
  });
}

const List<Recipe> recipes = [
  Recipe(
    name: 'Chicken Biryani',
    image: 'assets/images/biryani.jpg',
    time: '60 min',
    ingredients: [
      '500 g chicken',
      '2 cups basmati rice',
      '1 cup yogurt',
      '2 onions, sliced',
      '2 tomatoes, chopped',
      '2 tbsp biryani masala',
      '1/2 cup oil',
      'Mint, coriander and salt',
    ],
    steps: [
      'Soak the rice for 30 minutes.',
      'Fry the onions in oil until golden.',
      'Add chicken, yogurt, tomatoes, masala and salt. Cook until the chicken is tender.',
      'Boil the rice until it is 70 percent cooked, then drain.',
      'Layer the rice over the chicken and add mint and coriander.',
      'Cover and cook on low heat for 15 minutes.',
    ],
  ),
  Recipe(
    name: 'Cheese Pizza',
    image: 'assets/images/pizza.jpg',
    time: '40 min',
    ingredients: [
      '1 pizza dough',
      '1/2 cup pizza sauce',
      '1 1/2 cups mozzarella cheese',
      '1 capsicum, sliced',
      'A few olives',
      '1 tsp oregano',
    ],
    steps: [
      'Preheat the oven to 220°C.',
      'Roll the dough into a round base.',
      'Spread the sauce evenly over the base.',
      'Add cheese, capsicum and olives.',
      'Bake for 12 to 15 minutes until golden.',
      'Sprinkle oregano, slice and serve.',
    ],
  ),
  Recipe(
    name: 'Beef Burger',
    image: 'assets/images/burger.jpg',
    time: '30 min',
    ingredients: [
      '300 g minced beef',
      '2 burger buns',
      '2 cheese slices',
      'Lettuce, tomato and onion',
      '2 tbsp mayonnaise',
      'Salt and black pepper',
    ],
    steps: [
      'Mix the beef with salt and pepper.',
      'Shape into two flat patties.',
      'Cook on a hot pan until fully done in the middle.',
      'Place a cheese slice on each patty to melt.',
      'Toast the buns and spread mayonnaise.',
      'Add vegetables and patties, then serve.',
    ],
  ),
  Recipe(
    name: 'Creamy Pasta',
    image: 'assets/images/pasta.jpg',
    time: '25 min',
    ingredients: [
      '200 g pasta',
      '1 cup cream',
      '1/2 cup grated cheese',
      '2 garlic cloves, chopped',
      '1 tbsp butter',
      'Salt and black pepper',
    ],
    steps: [
      'Boil the pasta in salted water and drain.',
      'Melt butter and fry the garlic for one minute.',
      'Add cream and cheese and stir on low heat.',
      'Season with salt and pepper.',
      'Add the pasta, mix well and serve hot.',
    ],
  ),
  Recipe(
    name: 'Pancakes',
    image: 'assets/images/pancakes.jpg',
    time: '20 min',
    ingredients: [
      '1 cup flour',
      '1 egg',
      '3/4 cup milk',
      '2 tbsp sugar',
      '1 tsp baking powder',
      '1 tbsp butter',
      'Honey for serving',
    ],
    steps: [
      'Mix flour, sugar and baking powder.',
      'Add egg and milk and whisk until smooth.',
      'Heat a pan and grease it with butter.',
      'Pour in some batter and cook until bubbles appear.',
      'Flip and cook the other side.',
      'Serve with honey.',
    ],
  ),
  Recipe(
    name: 'Fresh Salad',
    image: 'assets/images/salad.jpg',
    time: '15 min',
    ingredients: [
      '1 cucumber',
      '2 tomatoes',
      '1 onion',
      'Lettuce leaves',
      '1 tbsp lemon juice',
      '1 tbsp olive oil',
      'Salt and black pepper',
    ],
    steps: [
      'Wash all the vegetables well.',
      'Chop them into bite-sized pieces.',
      'Mix lemon juice, olive oil, salt and pepper.',
      'Pour the dressing over the vegetables.',
      'Toss gently and serve fresh.',
    ],
  ),
];
