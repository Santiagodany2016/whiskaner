import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class WhiskanerAcademyPage extends StatefulWidget {
  const WhiskanerAcademyPage({Key? key}) : super(key: key);

  static String routeName = 'WhiskanerAcademy';
  static String routePath = '/whiskaner-academy';

  @override
  _WhiskanerAcademyPageState createState() => _WhiskanerAcademyPageState();
}

class _WhiskanerAcademyPageState extends State<WhiskanerAcademyPage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // Estado para controlar qué secciones están expandidas
  Map<int, bool> expandedSections = {};

  @override
  void initState() {
    super.initState();
    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'WhiskanerAcademy'});
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Scaffold(
      key: scaffoldKey,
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
            logFirebaseEvent('BACK_BUTTON_PRESSED');
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Whiskaner Academy',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Product Sans',
                color: Colors.white,
                fontSize: 22.0,
                letterSpacing: 0.0,
              ),
        ),
        actions: [],
        centerTitle: false,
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
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header principal
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0xE3121111),
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(
                      color: Color(0xFFFFD700),
                      width: 2.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8.0,
                        color: Color(0x40C2801B),
                        offset: Offset(0.0, 2.0),
                        spreadRadius: 1.0,
                      )
                    ],
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.school,
                              color: Color(0xFFFFD700),
                              size: 28.0,
                            ),
                            SizedBox(width: 12.0),
                            Text(
                              'Whiskaner Academy',
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    fontFamily: 'Product Sans',
                                    color: Color(0xFFFFD700),
                                    fontSize: 24.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.0),
                        Text(
                          'Welcome to the Ultimate Whisky Experience',
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    fontFamily: 'Product Sans',
                                    color: Color(0xFFF5F7FA),
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        SizedBox(height: 8.0),
                        Text(
                          'Whiskaner Academy is an educational and interactive journey to discover the art, culture, and pleasure behind the world of whisky. Designed for enthusiasts, the curious, and sensory explorers, this experience will take you from the basics to the extraordinary: history, types, regions, aromas, rituals, and discoveries.',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFF5F7FA),
                                    fontSize: 14.0,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24.0),

                // Secciones de la academia
                _buildAcademySection(
                  index: 1,
                  title: 'Whisky 101',
                  subtitle: 'Understand what makes whiskey unique',
                  tags: ['Basics', 'Ingredients', 'Varieties'],
                  content:
                      '''Whisky is an alcoholic beverage distilled from fermented grains, aged in barrels, and developed over time. Each step in its process—water, malt, yeast, wood, and climate—leaves its mark on the flavor.

Why explore whisky?
Whisky isn't just drunk, it's experienced. Its diversity makes it one of the most complex and fascinating drinks in the world. From a smoky Islay to the sweet notes of a Kentucky bourbon, whisky tells stories.

What will you discover?
• The differences between Scotch, Bourbon, Irish, and more
• How it's made and what makes it special
• What factors influence its flavor and aroma''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 2,
                  title: 'History of Whisky',
                  subtitle: 'A drink with soul and history',
                  tags: ['Origins', 'Timeline', 'Cultural legacy'],
                  content:
                      '''Before there were labels, designations, and distilleries, there was fire, grain, and spirit. Whisky was born from the alchemy between nature, time, and patience.

Where does whisky come from?
The word "whisky" comes from the Gaelic "uisge beatha," meaning "water of life." Celtic monks were pioneers in distilling fermented grains as a form of medicine and preservation.

Essential timeline:
• 1100s: Irish and Scottish monks adopt distillation techniques
• 1494: First record of production in Scotland
• 1707: The Act of Union increases taxes; illegal whisky is born
• 1800s: Iconic distilleries emerge and global export begins
• Today: More than 25 countries produce whiskey''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 3,
                  title: 'How Whisky is Made',
                  subtitle: 'From grain to spirit',
                  tags: ['Process', 'Craftsmanship', 'Maturation'],
                  content:
                      '''Whiskey making is an art that requires precision, time, and patience. The journey begins with something as humble as a grain and culminates in a bottle that encapsulates years of history, chemistry, and character.

Key stages of the process:
1. Grain selection: malted barley, corn, rye, or wheat
2. Malting: the barley is soaked, germinated, and dried
3. Milling and mashing: grain is ground and mixed with hot water
4. Fermentation: yeast transforms sugars into alcohol
5. Distillation: heated in copper stills, separating pure alcohol
6. Maturation: aged in oak barrels where time transforms flavor
7. Bottling: filtered, blended, and bottled

What makes each whisky unique?
• Grain type: defines sweetness, body, and spices
• Barrel type: American oak, European oak, ex-sherry, ex-bourbon
• Maturation time and climate conditions''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 4,
                  title: 'Key Ingredients and Types of Grain',
                  subtitle: 'The liquid heart begins in the earth',
                  tags: ['Ingredients', 'Grain types', 'Selection'],
                  content:
                      '''Whiskey is only as good as the ingredients that go into it. It all begins with a simple but strategic selection: the grain. This defines the character, texture, sweetness, spiciness, and even the fruity or toasty notes you'll find in your glass.

The essential ingredients:
1. Grain: barley, corn, rye, or wheat - each provides unique nuances
2. Water: key for maceration, fermentation, and dilution
3. Yeast: transforms sugars into alcohol and releases complex aromas

Types of grain and their influence:
• Malted barley: basis of single malt, provides notes of nut, cereal, honey
• Corn: dominant in bourbon, adds sweetness and smoothness
• Rye: spicy, dry, widely used in rye whiskey
• Wheat: lighter, creamier, gives whiskey smoothness''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 5,
                  title: 'Types of Barrels and Their Influence',
                  subtitle: 'Wood also speaks',
                  tags: ['Barrels', 'Oak influence', 'Maturation'],
                  content:
                      '''If grain defines the soul of whisky, the barrel gives it body, character, and memory. Most of the flavors, aromas, and color of whisky come from the time it spends in contact with oak.

American oak ex-bourbon barrel:
Used only once by law to age bourbon, these barrels contribute notes of vanilla, coconut, honey, ripe banana, and caramel.

European oak ex-sherry cask:
Gives whisky darker color, creamier texture, and intense flavors of dried fruit, nuts, spices, cinnamon, fig, and raisins.

Other barrels:
Distilleries experiment with rum barrels, wine casks, Madeira wine, sake, and more, adding exotic layers of flavor.

Fun fact: More than 60% of whisky's flavor comes from the barrel.''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 6,
                  title: 'Whisky Regions of the World',
                  subtitle: 'A liquid map of cultures and flavors',
                  tags: ['Scotland', 'Ireland', 'America', 'Japan', 'Global'],
                  content:
                      '''Although whisky is now produced in more than 25 countries, there are iconic regions that have shaped its character and reputation.

Scotland - The birthplace of the legend:
• Islay: Intense smokiness, peat, sea salt
• Speyside: Sweet and fruity, apple, pear, vanilla
• Highlands: Diverse, from salty coastal to floral
• Lowlands: Light, accessible, perfect for beginners
• Campbeltown: Robust, slightly salty with hints of smoke

Ireland: Smooth, accessible, triple distillation tradition
United States: Sweet bourbon, spicy rye, Tennessee whiskey
Japan: Harmony, precision, refined complexity

Each region bottles a vision of the world. Whisky is liquid culture.''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 7,
                  title: 'Sensory Tasting Techniques',
                  subtitle: 'The art of tasting with intention',
                  tags: ['Tasting', 'Senses', 'Technique'],
                  content:
                      '''Tasting whisky is much more than just drinking it. It is a ritual of exploration that involves all the senses.

Step 1: Observe
Hold the glass up to the light. Assess the color and viscosity.

Step 2: Smell (the nose)
Approach in waves, breathing gently. Identify fruity, sweet, spicy, or smoky notes.

Step 3: Taste
Take a small sip, let it roll over your tongue. Evaluate attack, texture, mid-palate, and finish.

Step 4: Reflect
What did it remind you of? What emotions did it evoke?

Tips for good tasting:
• Use a Glencairn glass
• Taste in a quiet environment
• Don't take more than 3-4 samples per session
• Add a drop of water to open hidden aromas''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 8,
                  title: 'Your First Guided Whisky',
                  subtitle: 'Start off on the right foot (and sip)',
                  tags: ['Beginner', 'First taste', 'Profile'],
                  content:
                      '''Choosing your first whisky shouldn't be intimidating. It's the beginning of a sensory adventure.

Recommended first whiskies:
• Sweet and round: Glenmorangie Original 10 Years
• Spicy and robust: Buffalo Trace Bourbon
• Smooth and fruity: Jameson Irish Whiskey

First tasting ritual:
1. Find a quiet place, free from distractions
2. Use a Glencairn or tulip glass
3. Serve at room temperature (64–72°F)
4. Pour no more than 30ml

Create your first taste profile:
• Sweetness: low/medium/high
• Body: light/medium/robust
• Dominant flavors
• Finish: short/medium/long''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 9,
                  title: 'Aroma and Flavor Laboratory',
                  subtitle: 'Train your nose, refine your palate',
                  tags: ['Aromas', 'Training', 'Sensory'],
                  content:
                      '''Whisky is a symphony of aromatic and flavor compounds. This sensory laboratory is a space to train your senses and expand your sensory vocabulary.

Aromatic families in whiskey:
• Fruity: apple, pear, tropical fruits, raisins, citrus
• Sweet: honey, vanilla, caramel, toasted sugar
• Spicy: cinnamon, nutmeg, clove, ginger
• Floral: lavender, chamomile, wildflowers
• Smoky/Earthy: peat, tar, leather, smoke, ash
• Woody: oak, cedar, sawdust
• Herbal: fresh grass, mint, green tea

Practical exercises:
• Create an aroma box with dry ingredients
• Try basic pairing with chocolate, nuts, or fruit
• Comparative tasting between different whiskeys''',
                ),

                SizedBox(height: 16.0),

                _buildAcademySection(
                  index: 10,
                  title: 'Profile and Style Maps',
                  subtitle: 'Navigate the world of whisky with intuition',
                  tags: ['Profiles', 'Styles', 'Navigation'],
                  content:
                      '''Just as wines have their aroma wheel, whisky can also be mapped. A sensory map helps identify profiles, styles, regions, and preferences clearly.

Four fundamental axes:
1. Intensity: from light to powerful
2. Sweetness: from dry and herbal to honey and caramel
3. Fruitiness vs. smokiness
4. Texture: from clean and crystalline to oily and dense

Main styles:
• Single Malt Scotch: tradition and purity
• Blended Whisky: balanced and accessible
• Bourbon: sweet, robust American icon
• Rye Whiskey: dry, spicy, pungent
• Irish Pot Still: oily with medium-high body
• Japanese Whiskey: floral, clean, balanced

Create your own map and explore new quadrants!''',
                ),

                SizedBox(height: 80.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAcademySection({
    required int index,
    required String title,
    required String subtitle,
    required List<String> tags,
    required String content,
  }) {
    bool isExpanded = expandedSections[index] ?? false;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xE3121111),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(
          color: isExpanded ? Color(0xFFFFD700) : Color(0x40C2801B),
          width: 1.0,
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
      child: Column(
        children: [
          // Header clickeable
          InkWell(
            onTap: () {
              setState(() {
                expandedSections[index] = !isExpanded;
              });
            },
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
              child: Row(
                children: [
                  // Ícono de libro
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: Color(0x33FFD700),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Icon(
                      Icons.menu_book,
                      color: Color(0xFFFFD700),
                      size: 24.0,
                    ),
                  ),
                  SizedBox(width: 16.0),

                  // Contenido del título
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    fontFamily: 'Product Sans',
                                    color: Color(0xFFF5F7FA),
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        SizedBox(height: 4.0),
                        Text(
                          subtitle,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFB0B0B0),
                                    fontSize: 13.0,
                                  ),
                        ),
                        SizedBox(height: 8.0),

                        // Tags
                        Wrap(
                          spacing: 6.0,
                          runSpacing: 4.0,
                          children: tags.map((tag) {
                            return Container(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  8.0, 4.0, 8.0, 4.0),
                              decoration: BoxDecoration(
                                color: Color(0x33FFD700),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Text(
                                tag,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Poppins',
                                      color: Color(0xFFFFD700),
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),

                  // Ícono de expansión
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Color(0xFFFFD700),
                    size: 24.0,
                  ),
                ],
              ),
            ),
          ),

          // Contenido expandible
          if (isExpanded)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0x1AFFD700),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12.0),
                  bottomRight: Radius.circular(12.0),
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                child: Text(
                  content,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Poppins',
                        color: Color(0xFFF5F7FA),
                        fontSize: 14.0,
                      ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
