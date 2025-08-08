class Cocktail {
  final String name;
  final List<String> ingredients;
  final List<String> preparationSteps;
  final String pairing;
  final String category;

  Cocktail({
    required this.name,
    required this.ingredients,
    required this.preparationSteps,
    required this.pairing,
    required this.category,
  });
}

class CocktailCategory {
  final String name;
  final String emoji;
  final String tag;
  final List<Cocktail> cocktails;

  CocktailCategory({
    required this.name,
    required this.emoji,
    required this.tag,
    required this.cocktails,
  });

  static List<CocktailCategory> getAllCategories() {
    return [
      // Classic Cocktails
      CocktailCategory(
        name: 'Classic Cocktails',
        emoji: '🗂️',
        tag: '#classic',
        cocktails: [
          Cocktail(
            name: 'Old Fashioned',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Aged gouda or sharp cheddar',
            category: 'Classic Cocktails',
          ),
          Cocktail(
            name: 'Manhattan',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Roasted almonds and smoked ham',
            category: 'Classic Cocktails',
          ),
          Cocktail(
            name: 'Whiskey Sour',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Charcuterie with spicy salami',
            category: 'Classic Cocktails',
          ),
          Cocktail(
            name: 'Mint Julep',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Dark chocolate with 70% cocoa',
            category: 'Classic Cocktails',
          ),
          Cocktail(
            name: 'Boulevardier',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Roasted almonds and smoked ham',
            category: 'Classic Cocktails',
          ),
          Cocktail(
            name: 'Rob Roy',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Roasted almonds and smoked ham',
            category: 'Classic Cocktails',
          ),
          Cocktail(
            name: 'Sazerac',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Dark chocolate with 70% cocoa',
            category: 'Classic Cocktails',
          ),
          Cocktail(
            name: 'Godfather',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Charcuterie with spicy salami',
            category: 'Classic Cocktails',
          ),
        ],
      ),

      // Citrusy & Refreshing
      CocktailCategory(
        name: 'Citrusy & Refreshing',
        emoji: '🍋',
        tag: '#refreshing',
        cocktails: [
          Cocktail(
            name: 'Lynchburg Lemonade',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Goat cheese with honey drizzle',
            category: 'Citrusy & Refreshing',
          ),
          Cocktail(
            name: 'John Collins',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Fresh strawberries and mint',
            category: 'Citrusy & Refreshing',
          ),
          Cocktail(
            name: 'Whisky Rickey',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Light sushi rolls or ceviche',
            category: 'Citrusy & Refreshing',
          ),
          Cocktail(
            name: 'Whisky Smash',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Goat cheese with honey drizzle',
            category: 'Citrusy & Refreshing',
          ),
          Cocktail(
            name: 'Ginger Highball',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Light sushi rolls or ceviche',
            category: 'Citrusy & Refreshing',
          ),
          Cocktail(
            name: 'Mamie Taylor',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Fresh strawberries and mint',
            category: 'Citrusy & Refreshing',
          ),
          Cocktail(
            name: 'Gold Rush',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Fresh strawberries and mint',
            category: 'Citrusy & Refreshing',
          ),
          Cocktail(
            name: 'Paper Plane',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Goat cheese with honey drizzle',
            category: 'Citrusy & Refreshing',
          ),
        ],
      ),

      // Exotic & Creative
      CocktailCategory(
        name: 'Exotic & Creative',
        emoji: '🌺',
        tag: '#exotic',
        cocktails: [
          Cocktail(
            name: 'Blood and Sand',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Chili chocolate truffles',
            category: 'Exotic & Creative',
          ),
          Cocktail(
            name: 'Penicillin',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Chili chocolate truffles',
            category: 'Exotic & Creative',
          ),
          Cocktail(
            name: 'New York Sour',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Chili chocolate truffles',
            category: 'Exotic & Creative',
          ),
          Cocktail(
            name: 'Apple Whisky Fizz',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Chili chocolate truffles',
            category: 'Exotic & Creative',
          ),
          Cocktail(
            name: 'Smoke & Spices',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Chili chocolate truffles',
            category: 'Exotic & Creative',
          ),
          Cocktail(
            name: 'Tokyo Sour',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Chili chocolate truffles',
            category: 'Exotic & Creative',
          ),
          Cocktail(
            name: 'Tamarindo Smash',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Thai chicken skewers with peanut sauce',
            category: 'Exotic & Creative',
          ),
          Cocktail(
            name: 'Caribbean Barrel',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Spicy mango chutney and shrimp',
            category: 'Exotic & Creative',
          ),
        ],
      ),

      // Smoky & Robust
      CocktailCategory(
        name: 'Smoky & Robust',
        emoji: '🔥',
        tag: '#smoky',
        cocktails: [
          Cocktail(
            name: 'Rusty Nail',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Sea salt dark chocolate',
            category: 'Smoky & Robust',
          ),
          Cocktail(
            name: 'Black Boulevardier',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Blue cheese and fig jam',
            category: 'Smoky & Robust',
          ),
          Cocktail(
            name: 'Smoked Old Fashioned',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'BBQ brisket sliders',
            category: 'Smoky & Robust',
          ),
          Cocktail(
            name: 'Islay Martini',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Smoked almonds and roasted pork',
            category: 'Smoky & Robust',
          ),
          Cocktail(
            name: 'The Peat Beast',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Blue cheese and fig jam',
            category: 'Smoky & Robust',
          ),
          Cocktail(
            name: 'Leather & Oak',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Blue cheese and fig jam',
            category: 'Smoky & Robust',
          ),
          Cocktail(
            name: 'Dram on Fire',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Sea salt dark chocolate',
            category: 'Smoky & Robust',
          ),
          Cocktail(
            name: 'Wild Campfire',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Blue cheese and fig jam',
            category: 'Smoky & Robust',
          ),
        ],
      ),

      // Nighttime & Intimate
      CocktailCategory(
        name: 'Nighttime & Intimate',
        emoji: '🌙',
        tag: '#intimate',
        cocktails: [
          Cocktail(
            name: 'Godmother',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Vanilla bean panna cotta',
            category: 'Nighttime & Intimate',
          ),
          Cocktail(
            name: 'Maple Old Fashioned',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Vanilla bean panna cotta',
            category: 'Nighttime & Intimate',
          ),
          Cocktail(
            name: 'Chai Whisky Latte',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Cinnamon rolls or spiced cake',
            category: 'Nighttime & Intimate',
          ),
          Cocktail(
            name: 'Irish Coffee',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Cinnamon rolls or spiced cake',
            category: 'Nighttime & Intimate',
          ),
          Cocktail(
            name: 'Nutty Manhattan',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Dried dates and walnuts',
            category: 'Nighttime & Intimate',
          ),
          Cocktail(
            name: 'Nightcap Elixir',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Chocolate-covered espresso beans',
            category: 'Nighttime & Intimate',
          ),
          Cocktail(
            name: 'Chocolate Boulevardier',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Dried dates and walnuts',
            category: 'Nighttime & Intimate',
          ),
          Cocktail(
            name: 'Whisky Hot Toddy',
            ingredients: [
              '60 ml whisky',
              '20 ml complementary liqueur',
              '15 ml citrus juice',
              '10 ml simple syrup',
              'Ice and garnish as desired'
            ],
            preparationSteps: [
              'Add all ingredients into a shaker with ice.',
              'Shake well for 15–20 seconds.',
              'Strain into a chilled glass.',
              'Garnish with orange peel, herbs or fruit.'
            ],
            pairing: 'Dried dates and walnuts',
            category: 'Nighttime & Intimate',
          ),
        ],
      ),
    ];
  }
}
