import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '../whiskaner_academy/whiskaner_academy_page.dart';
import '../../components/academy_app_bar_button_compact.dart';
import 'cocktail_model.dart';

class CocktailsPage extends StatefulWidget {
  const CocktailsPage({Key? key}) : super(key: key);

  @override
  State<CocktailsPage> createState() => _CocktailsPageState();
}

class _CocktailsPageState extends State<CocktailsPage> {
  List<CocktailCategory> categories = [];
  int currentCategoryIndex = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    categories = CocktailCategory.getAllCategories();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToCategory(int categoryIndex) {
    setState(() {
      currentCategoryIndex = categoryIndex;
    });
  }

  void _goToNextCategory() {
    if (currentCategoryIndex < categories.length - 1) {
      setState(() {
        currentCategoryIndex++;
      });
    }
  }

  void _goToPreviousCategory() {
    if (currentCategoryIndex > 0) {
      setState(() {
        currentCategoryIndex--;
      });
    }
  }

  Widget _buildCategoryFilterChips() {
    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Text(
            'Cocktail Categories',
            style: TextStyle(
              color: Color(0xFFF5F7FA),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.asMap().entries.map((entry) {
                int index = entry.key;
                CocktailCategory category = entry.value;
                bool isSelected = index == currentCategoryIndex;

                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => _scrollToCategory(index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? Color(0xFFD4AF37) : Color(0xE3121111),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Color(0xFFD4AF37),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: Color(0x40C2801B),
                            offset: Offset(0.0, 2.0),
                            spreadRadius: 0.0,
                          )
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            category.emoji,
                            style: TextStyle(fontSize: 16),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            category.name,
                            style: TextStyle(
                              color:
                                  isSelected ? Colors.black : Color(0xFFF5F7FA),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCocktailCard(Cocktail cocktail) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Color(0xE3121111),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFD4AF37), width: 1),
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x40C2801B),
            offset: Offset(0.0, 2.0),
            spreadRadius: 0.0,
          )
        ],
      ),
      child: ExpansionTile(
        title: Text(
          cocktail.name,
          style: TextStyle(
            color: Color(0xFFF5F7FA),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconColor: Color(0xFFD4AF37),
        collapsedIconColor: Color(0xFFD4AF37),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ingredients
                Text(
                  '🥃 Ingredients:',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ...cocktail.ingredients.map((ingredient) => Padding(
                      padding: const EdgeInsets.only(left: 16, bottom: 4),
                      child: Text(
                        '• $ingredient',
                        style: TextStyle(
                          color: Color(0xFFF5F7FA),
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    )),
                const SizedBox(height: 16),

                // Preparation
                Text(
                  '🍸 Preparation:',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                ...cocktail.preparationSteps.asMap().entries.map((entry) {
                  int idx = entry.key;
                  String step = entry.value;
                  return Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 4),
                    child: Text(
                      '${idx + 1}. $step',
                      style: TextStyle(
                        color: Color(0xFFF5F7FA),
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 16),

                // Pairing
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Color(0x40D4AF37),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '🥂 Suggested Pairing:',
                        style: TextStyle(
                          color: Color(0xFFD4AF37),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        cocktail.pairing,
                        style: TextStyle(
                          color: Color(0xFFF5F7FA),
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Previous Button
          currentCategoryIndex > 0
              ? ElevatedButton.icon(
                  onPressed: _goToPreviousCategory,
                  icon: Icon(Icons.arrow_back, color: Colors.black, size: 18),
                  label: Text(
                    'Previous',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFD4AF37),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                )
              : Container(),

          // Next Button
          currentCategoryIndex < categories.length - 1
              ? ElevatedButton.icon(
                  onPressed: _goToNextCategory,
                  icon:
                      Icon(Icons.arrow_forward, color: Colors.black, size: 18),
                  label: Text(
                    'Go to ${categories[currentCategoryIndex + 1].name}',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFD4AF37),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                )
              : Container(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentCategory = categories[currentCategoryIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 24.0,
          ),
          onPressed: () {
            context.pushReplacementNamed('Landing');
          },
        ),
        title: Text(
          'Whisky Cocktails',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Product Sans',
                color: Colors.white,
                fontSize: 22.0,
                letterSpacing: 0.0,
              ),
        ),
        centerTitle: false,
        actions: [
          AcademyAppBarButtonCompact(),
        ],
        elevation: 2.0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset(
              'assets/images/Untitled_design_(7).png',
            ).image,
            opacity: 0.8,
          ),
          color: Colors.black,
        ),
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with logo
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0x80000000),
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8.0,
                        color: Color(0x33000000),
                        offset: Offset(0.0, 2.0),
                        spreadRadius: 1.0,
                      )
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            'assets/images/clearlogo.png',
                            width: 150.0,
                            height: 60.0,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '75 Premium Cocktails',
                          style: TextStyle(
                            color: Color(0xFFF5F7FA),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Organized by thematic categories',
                          style: TextStyle(
                            color: Color(0xFFD4AF37),
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Category filters
                _buildCategoryFilterChips(),

                const SizedBox(height: 20),

                // Current category title
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xE3121111),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0xFFD4AF37), width: 2),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 4.0,
                        color: Color(0x40C2801B),
                        offset: Offset(0.0, 2.0),
                        spreadRadius: 0.0,
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        currentCategory.emoji,
                        style: TextStyle(fontSize: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentCategory.name,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${currentCategory.cocktails.length} cocktails • ${currentCategory.tag}',
                              style: TextStyle(
                                color: Color(0xFFD4AF37),
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // List of cocktails for current category
                ...currentCategory.cocktails
                    .map((cocktail) => _buildCocktailCard(cocktail)),

                // Navigation buttons
                _buildNavigationButtons(),

                // Extra padding at the end
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
