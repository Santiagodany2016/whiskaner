import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WhiskanerDictionaryPage extends StatefulWidget {
  const WhiskanerDictionaryPage({Key? key}) : super(key: key);

  static String routeName = 'WhiskanerDictionary';
  static String routePath = '/whiskaner-dictionary';

  @override
  _WhiskanerDictionaryPageState createState() =>
      _WhiskanerDictionaryPageState();
}

class _WhiskanerDictionaryPageState extends State<WhiskanerDictionaryPage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  Map<int, bool> expandedSections = {};

  @override
  void initState() {
    super.initState();
    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'WhiskanerDictionary'});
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
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 24.0),
          onPressed: () {
            logFirebaseEvent('BACK_BUTTON_PRESSED');
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Whiskaner Dictionary',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Product Sans',
                color: Colors.white,
                fontSize: 22.0,
                letterSpacing: 0.0,
              ),
        ),
        centerTitle: false,
        elevation: 2.0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset('assets/images/Untitled_design_(7).png').image,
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
                    border: Border.all(color: Color(0xFFFFD700), width: 2.0),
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
                            Icon(Icons.menu_book,
                                color: Color(0xFFFFD700), size: 28.0),
                            SizedBox(width: 12.0),
                            Text(
                              'Whiskaner Dictionary',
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
                          'Your Complete Whisky Knowledge Base',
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
                          'Explore over 240 whisky terms organized into 9 comprehensive categories. From production processes to tasting notes, discover the language that defines the world of whisky.',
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

                // Secciones del diccionario
                _buildDictionarySection(
                  index: 1,
                  title: 'Legal and Commercial Terms',
                  subtitle: 'Regulations, standards, and commercial aspects',
                  icon: Icons.gavel,
                  tags: ['ABV', 'Age Statement', 'Angels Share', 'Aftershots'],
                  termCount: 4,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 2,
                  title: 'Production Processes',
                  subtitle: 'From grain to glass - the making of whisky',
                  icon: Icons.precision_manufacturing,
                  tags: [
                    'Distillation',
                    'Fermentation',
                    'Mashing',
                    'Maturation'
                  ],
                  termCount: 7,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 3,
                  title: 'Ingredients and Raw Materials',
                  subtitle: 'The building blocks of great whisky',
                  icon: Icons.grass,
                  tags: ['Barley', 'Bourbon', 'Barrel', 'Blend'],
                  termCount: 9,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 4,
                  title: 'Cultural and Social Terms',
                  subtitle: 'The heritage and traditions of whisky',
                  icon: Icons.people,
                  tags: ['Dram', 'Finish', 'Heads', 'Heart'],
                  termCount: 16,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 5,
                  title: 'Regions and Traditions',
                  subtitle: 'Geographic origins and regional styles',
                  icon: Icons.public,
                  tags: ['Highlands', 'Islay', 'Irish', 'Japanese'],
                  termCount: 14,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 6,
                  title: 'Types and Styles of Whisky',
                  subtitle: 'Classifications and whisky varieties',
                  icon: Icons.category,
                  tags: ['Single Malt', 'Blended', 'Bourbon', 'Rye'],
                  termCount: 13,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 7,
                  title: 'Sensory and Flavor Terms',
                  subtitle: 'Tasting, aroma, and sensory evaluation',
                  icon: Icons.wine_bar,
                  tags: ['Nose', 'Palate', 'Finish', 'Mouthfeel'],
                  termCount: 21,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 8,
                  title: 'Tools and Equipment',
                  subtitle: 'Instruments and apparatus of whisky making',
                  icon: Icons.build,
                  tags: ['Still', 'Cask', 'Quaich', 'Spirit Safe'],
                  termCount: 29,
                ),

                SizedBox(height: 16.0),

                _buildDictionarySection(
                  index: 9,
                  title: 'Miscellaneous and Modern Terms',
                  subtitle: 'Contemporary concepts and emerging trends',
                  icon: Icons.new_releases,
                  tags: ['Craft', 'Innovation', 'Investment', 'Digital'],
                  termCount: 126,
                ),

                SizedBox(height: 80.0),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDictionarySection({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
    required List<String> tags,
    required int termCount,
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
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: Color(0x33FFD700),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Icon(icon, color: Color(0xFFFFD700), size: 24.0),
                  ),
                  SizedBox(width: 16.0),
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
                  Container(
                    padding: EdgeInsetsDirectional.fromSTEB(8.0, 4.0, 8.0, 4.0),
                    decoration: BoxDecoration(
                      color: Color(0x33FFD700),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Text(
                      '$termCount',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Poppins',
                            color: Color(0xFFFFD700),
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  SizedBox(width: 8.0),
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
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dictionary content for $title will be displayed here. This section contains $termCount terms related to whisky knowledge.',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Poppins',
                            color: Color(0xFFF5F7FA),
                            fontSize: 14.0,
                          ),
                    ),
                    SizedBox(height: 16.0),
                    _buildCategoryContent(index),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCategoryContent(int categoryIndex) {
    switch (categoryIndex) {
      case 1: // Legal and Commercial Terms
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard(
                'ABV',
                'Alcohol by Volume; a standard measure used to quantify the percentage of ethanol in an alcoholic beverage.',
                'A whisky labeled 40% ABV contains 40% pure alcohol by volume.'),
            _buildTermCard(
                'Aftershots',
                'The final part of the distillation run, containing heavier alcohols and fusel oils, typically discarded or redistilled.',
                'Also known as \'tails\' or \'feints,\' aftershots are not used in the final whisky product.'),
            _buildTermCard(
                'Age statement',
                'The number of years the youngest whisky in a bottle has spent maturing in a cask.',
                'A whisky labeled "12 Years Old" must contain only whisky aged a minimum of 12 years.'),
            _buildTermCard(
                'Angels\' Share',
                'The portion of whisky lost to evaporation during the aging process in the barrel.',
                'The warmer the climate, the greater the angel\'s share; some distilleries lose up to 10% per year.'),
          ],
        );
      case 2: // Production Processes
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard(
                'Backset',
                'The acidic residue left in the still after distillation, often added back to the next mash to control pH and aid fermentation.',
                'Common in American whiskey making, especially for sour mash bourbon.'),
            _buildTermCard(
                'Saccharification',
                'The enzymatic process of converting starches in grains into fermentable sugars during mashing.',
                'This step is essential for fermentation, as yeast can only digest sugar, not starch.'),
            _buildTermCard(
                'Open fermentation',
                'A fermentation method using vessels open to the air, allowing interaction with ambient microbes.',
                'Common in traditional distilleries; adds complexity and potential wild yeast influence.'),
            _buildTermCard(
                'Yeast propagation',
                'The process of growing yeast in controlled conditions before adding it to the mash.',
                'Helps ensure consistent fermentation and flavor development.'),
            _buildTermCard(
                'Triple distillation',
                'The process of distilling a spirit three times, usually in pot stills, to increase purity and smoothness.',
                'Common in Irish whiskey production; produces a lighter, cleaner spirit.'),
            _buildTermCard(
                'Low wines',
                'The product of the first distillation, typically around 20–25% ABV, sent to the spirit still for redistillation.',
                'Low wines are impure and must be distilled again to reach drinkable strength.'),
            _buildTermCard(
                'High wines',
                'The final product from the spirit still, containing the desired cut of alcohol for maturation.',
                'Also called the \'heart of the run\'; represents the usable spirit that goes into casks.'),
          ],
        );
      case 3: // Ingredients and Raw Materials
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard('Barley', 'A cereal grain, most commonly malted, that serves as the primary ingredient in malt whisky production.', 'Barley contributes enzymes necessary for converting starch into sugar during mashing.'),
            _buildTermCard('Barrel', 'A wooden container, traditionally made of oak, used for aging whisky.', 'Barrels influence whisky flavor through interaction with the wood and air.'),
            _buildTermCard('Barrel proof', 'A term indicating that the whisky was bottled at or near the strength it had while in the barrel, with little or no dilution.', 'Often used interchangeably with "cask strength," especially in the U.S.'),
            _buildTermCard('Bere barley', 'One of the oldest cultivated barley varieties in Scotland, offering earthy and rustic character.', 'Used by some traditional distilleries as a heritage grain.'),
            _buildTermCard('Blend', 'A whisky composed of different malt and/or grain whiskies from multiple distilleries.', 'Most commercial Scotch and Irish whiskies are blends.'),
            _buildTermCard('Blended malt', 'A whisky made from a blend of single malts from different distilleries, without any grain whisky.', 'Previously called "vatted malt," this style allows flavor diversity while staying within malt whisky.'),
            _buildTermCard('Bottled in bond', 'A U.S. designation for spirits produced in one distillation season, by one distiller, at one distillery, aged in a federally bonded warehouse for at least four years and bottled at 50% ABV.', 'Created under the Bottled-in-Bond Act of 1897 to guarantee whisky authenticity.'),
            _buildTermCard('Bourbon', 'An American whiskey made from a mashbill of at least 51% corn, aged in new charred oak barrels.', 'Can be produced anywhere in the U.S., though Kentucky is most famous for it.'),
            _buildTermCard('Bung', 'A stopper used to seal a barrel or cask.', 'Bungs are removed when sampling, filling, or emptying barrels.'),
          ],
        );
      case 4: // Cultural and Social Terms
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard('Dram', 'A small measure of whisky, traditionally around 1/8 of a fluid ounce.', 'Commonly used in Scotland to refer informally to a serving of whisky.'),
            _buildTermCard('Dunnage warehouse', 'A traditional style of warehouse with earth floors and thick stone walls used for aging whisky.', 'Offers stable temperature and humidity, contributing to slower, more even maturation.'),
            _buildTermCard('Ethanol', 'The consumable alcohol found in whisky, produced by yeast during fermentation.', 'Measured as ABV, ethanol concentration determines strength and burn in whisky.'),
            _buildTermCard('Feints', 'The tail end of the distillation run, containing heavier alcohols and off-flavors.', 'Typically redistilled or discarded; also called aftershots or tails.'),
            _buildTermCard('Fermentation', 'The process where yeast converts sugars in the mash into ethanol and CO₂.', 'Essential stage that generates both alcohol and precursor flavor compounds.'),
            _buildTermCard('Fermenter', 'A container used to hold mash during fermentation, where yeast converts sugars into alcohol.', 'Can be made of stainless steel or wood; the shape and material can affect flavor.'),
            _buildTermCard('Finish', 'The final stage in maturation where whisky is transferred to a different cask type to enhance flavor.', 'Common finish casks include sherry, port, rum, and wine barrels.'),
            _buildTermCard('First-fill', 'A cask that has been used once before to age another spirit or wine, now being used for the first time to age whisky.', 'First-fill bourbon or sherry casks impart stronger flavors than refill casks.'),
            _buildTermCard('Flavored whisky', 'Whisky to which natural or artificial flavors have been added, often with lower ABV.', 'Popular in the U.S. market; includes honey, apple, cinnamon-flavored variants.'),
            _buildTermCard('Flavoring grain', 'The secondary grain in a bourbon mashbill, such as rye or wheat, which influences the flavor profile.', 'Rye brings spice; wheat brings softness and sweetness.'),
            _buildTermCard('Floor malting', 'Traditional method of germinating barley on a malting floor, turned manually.', 'Now rare due to labor intensity but prized for heritage malts.'),
            _buildTermCard('Foreshots', 'The initial output from the still during distillation, containing undesirable compounds like methanol.', 'Always discarded or recycled to prevent off-flavors or toxicity.'),
            _buildTermCard('Grain whisky', 'Whisky made using grains other than malted barley and usually distilled in a column still.', 'Used in blends to add body and reduce cost; also bottled on its own.'),
            _buildTermCard('Green malt', 'Barley that has germinated during malting but has not yet been kilned.', 'Extremely moist; fragile stage before drying in the kiln.'),
            _buildTermCard('Grist', 'Coarsely ground malted barley prepared for mashing.', 'Consistency of the grist affects sugar extraction efficiency.'),
            _buildTermCard('Heads', 'The first portion of the distillation run, rich in volatile and undesirable compounds like methanol.', 'Always separated from the final spirit to ensure safety and quality.'),
          ],
        );
      case 5: // Regions and Traditions
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard('Highlands', 'One of the major whisky-producing regions in Scotland, known for diverse styles ranging from light and floral to rich and peaty.', 'Glenmorangie and Dalmore are notable Highland distilleries.'),
            _buildTermCard('Hogshead', 'A large cask used in whisky maturation, typically around 250 liters, often made by rebuilding bourbon barrels.', 'Common in Scotch maturation; holds more whisky than a standard barrel.'),
            _buildTermCard('Independent bottler', 'A company that buys whisky from distilleries and bottles it under its own label.', 'Often highlight unique casks or expressions not available from the original distillery.'),
            _buildTermCard('Intermediate still', 'A still used in triple distillation, situated between the wash still and the spirit still.', 'Most commonly found in Irish distilleries practicing triple distillation.'),
            _buildTermCard('Irish whiskey', 'Whiskey distilled and matured in Ireland, often triple-distilled and known for its smoothness.', 'Includes pot still, malt, and grain styles; must be aged at least 3 years in wooden casks.'),
            _buildTermCard('Islands', 'Whisky-producing islands of Scotland outside Islay, such as Skye, Orkney, and Mull.', 'Known for maritime, peaty, and sometimes herbal characteristics.'),
            _buildTermCard('Islay', 'A small island off Scotland\'s west coast, famous for heavily peated single malts.', 'Distilleries like Laphroaig and Ardbeg produce bold, smoky expressions.'),
            _buildTermCard('Japanese whisky', 'Whisky produced in Japan, typically inspired by Scottish methods and known for precision and elegance.', 'Often uses imported barley and features blends and single malts; brands include Nikka and Suntory.'),
            _buildTermCard('Jigger', 'A bartending tool used to measure a specific amount of whisky or spirit.', 'Standard jiggers measure 1.5 oz on one side and 0.75 or 1 oz on the other.'),
            _buildTermCard('Kiln', 'A drying chamber used in the malting process to halt germination, often using peat smoke.', 'Peated whisky often begins in kilns where the smoke flavor is imparted to the barley.'),
            _buildTermCard('Lincoln County Process', 'A filtering method used in Tennessee whiskey, where new-make spirit is passed through sugar maple charcoal.', 'Legally required for Tennessee whiskey, except for a few exemptions like Prichard\'s.'),
            _buildTermCard('Lowlands', 'A whisky region in southern Scotland, known for light, grassy, and floral single malts.', 'Distilleries include Auchentoshan and Glenkinchie.'),
            _buildTermCard('Lyne arm', 'The pipe that connects the top of a pot still to the condenser, affecting reflux and spirit character.', 'Its angle and shape influence the weight and complexity of the final spirit.'),
          ],
        );
      case 6: // Types and Styles of Whisky
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard('Malt', 'Barley or another grain that has been soaked, germinated, and dried for use in whisky production.', 'Malted barley is essential for Scotch single malts.'),
            _buildTermCard('Malt whisky', 'Whisky made from 100% malted barley, typically distilled in pot stills.', 'Includes both single malt and blended malt whiskies.'),
            _buildTermCard('Malted', 'Describes grain that has undergone the malting process of germination and drying.', 'Malted barley is used for flavor and enzyme activity in fermentation.'),
            _buildTermCard('Marrying', 'The process of allowing blended or mixed whiskies to rest before bottling for flavor integration.', 'Typically done in neutral containers or casks.'),
            _buildTermCard('Mash', 'A mixture of ground grain (grist) and water prepared to extract sugars for fermentation.', 'The temperature and grain mix affect the mash\'s sugar yield.'),
            _buildTermCard('Mash tub/tun', 'The vessel where the mashing process occurs.', 'Stainless steel or traditional copper tubs are used to convert starch into fermentable sugar.'),
            _buildTermCard('Mashbill', 'The recipe of grains used to make a batch of whisky.', 'Common in American whiskey; bourbon requires at least 51% corn in the mashbill.'),
            _buildTermCard('Master blender', 'The individual responsible for selecting and combining whiskies to create a consistent or innovative flavor profile.', 'Essential role in blended whisky production.'),
            _buildTermCard('Master distiller', 'Oversees the production process, often regarded as the head of whisky creation.', 'The figurehead of the distillery, balancing tradition and innovation.'),
            _buildTermCard('Maturation', 'The aging process of whisky in barrels, during which it acquires flavor and complexity.', 'Legally required for whisky; usually a minimum of 3 years.'),
            _buildTermCard('Middle cut', 'The central portion of the distillate collected for maturation, also known as the heart.', 'The most desirable portion in pot still distillation.'),
            _buildTermCard('Moonshine', 'Traditionally, illicit or unaged distilled spirit; now sometimes refers to legal white whisky.', 'Clear, high-proof spirit not aged in barrels.'),
            _buildTermCard('Mothballed', 'A distillery that is closed but maintained in a condition to be reopened in the future.', 'Mothballed distilleries may retain equipment and aging stock.'),
          ],
        );
      case 7: // Sensory and Flavor Terms
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard('Mouthfeel', 'The physical texture and weight of the whisky as perceived in the mouth.', 'Can be described as oily, creamy, thin, or drying, and influences perceived richness.'),
            _buildTermCard('NAS', 'Stands for \'No Age Statement,\' meaning the bottle does not disclose the age of the whisky.', 'NAS whiskies still meet legal aging requirements; often used to allow more flexibility in blending.'),
            _buildTermCard('NDP', 'Non-Distiller Producer; a company that bottles whisky sourced from other distilleries.', 'Common in the U.S., these brands may blend or bottle under their own label.'),
            _buildTermCard('Neat', 'Whisky served plain, without ice or mixers.', 'Often preferred in tastings to assess the whisky\'s true profile.'),
            _buildTermCard('Neck', 'The narrow part at the top of a pot still or a bottle.', 'In pot stills, it affects reflux and flavor refinement.'),
            _buildTermCard('New make', 'The clear, unaged spirit that comes off the still before it enters the cask for maturation.', 'Also known as white dog in the U.S.; gives insight into the base character of a whisky.'),
            _buildTermCard('No age statement', 'A whisky bottle that does not declare the age of the contents.', 'Used to give distillers flexibility while meeting minimum legal aging.'),
            _buildTermCard('Non-chill filtered', 'Whisky that has not been chill filtered, leaving flavor and texture compounds intact.', 'May appear cloudy when cooled or diluted, but preserves richness and character.'),
            _buildTermCard('Non-distiller producer', 'See NDP; a company that bottles whisky made by another distillery.', 'NDPs are sometimes transparent about their source; others may not disclose it.'),
            _buildTermCard('Nose', 'The aroma or bouquet of a whisky, perceived by smelling.', 'Key part of whisky evaluation; reveals complexity, maturity, and faults.'),
            _buildTermCard('On the rocks', 'Whisky served over ice cubes.', 'The ice chills and dilutes the whisky over time, softening flavors.'),
            _buildTermCard('Oxidation', 'The process in which whisky interacts with oxygen, affecting aroma and taste.', 'Happens during maturation and after bottle opening; can mellow or dull whisky.'),
            _buildTermCard('Pagoda roof', 'A distinctive vented roof structure found on traditional Scottish maltings.', 'Designed to help extract peat smoke during drying of malted barley.'),
            _buildTermCard('Peat', 'Decomposed plant material found in bogs, used to smoke barley in whisky production.', 'Imparts smoky, earthy flavors; common in Islay and some Highland whiskies.'),
            _buildTermCard('Phenols', 'Chemical compounds derived from peat smoke that contribute to smoky, medicinal, and earthy aromas in whisky.', 'Measured in PPM (phenol parts per million), phenols indicate the level of peat influence.'),
            _buildTermCard('Pipette', 'A small tool used to add precise drops of water to whisky during tasting.', 'Helps open up aromas and soften alcohol bite in high-proof whiskies.'),
            _buildTermCard('Poitín', 'A traditional Irish spirit, often unaged, historically produced illicitly.', 'Now legally produced and bottled; usually clear and high in alcohol.'),
            _buildTermCard('Pot ale', 'The protein-rich residue left in the wash still after distillation.', 'Often used as animal feed or for biogas production.'),
            _buildTermCard('Pot still', 'A traditional copper still used for batch distillation, essential for malt whisky.', 'Its shape affects spirit character; commonly used in Scotland and Ireland.'),
            _buildTermCard('PPM', 'Phenol Parts per Million; a measurement of peat influence in malted barley or whisky.', 'A whisky with 40 PPM is considered heavily peated.'),
            _buildTermCard('Proof', 'A measure of alcohol content; in the U.S., it is twice the ABV.', 'A whisky at 100 proof contains 50% alcohol by volume.'),
          ],
        );
      case 8: // Tools and Equipment
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard('Quaich', 'A traditional Scottish shallow drinking cup with two handles, used for ceremonial whisky toasts.', 'Symbolizes friendship and hospitality; often used at whisky tastings and events.'),
            _buildTermCard('Quarter cask', 'A small cask holding approximately 50 liters, about a quarter the size of a standard American barrel.', 'Increases surface contact between spirit and wood, accelerating maturation.'),
            _buildTermCard('Rackhouse/rickhouse', 'A warehouse used to age whisky barrels, often stacked in wooden racks.', 'Temperature variation in different rackhouse levels affects maturation rates.'),
            _buildTermCard('Refill', 'A cask that has been used multiple times before for maturing whisky.', 'Extracts fewer wood flavors, allowing distillate character to shine.'),
            _buildTermCard('Reflux', 'The process in a still where vapor condenses and falls back down, increasing spirit purity.', 'Higher reflux results in lighter, cleaner spirit.'),
            _buildTermCard('Rick', 'Wooden framework used to stack and support barrels in a rackhouse.', 'Allows airflow and barrel accessibility during aging.'),
            _buildTermCard('Rye', 'A type of grain commonly used in American and Canadian whisky, known for spicy and bold flavors.', 'U.S. rye whiskey must contain at least 51% rye in the mashbill.'),
            _buildTermCard('Saladin box', 'A mechanical malting system with perforated floors and turners for germinating barley.', 'Replaced traditional floor malting in many large distilleries.'),
            _buildTermCard('Scotch', 'Whisky made in Scotland according to legal specifications, including aging at least three years in oak casks.', 'Includes single malt, blended malt, single grain, and blended Scotch whisky.'),
            _buildTermCard('Shell and tube condenser', 'A type of heat exchanger used in distillation to condense alcohol vapor into liquid.', 'Commonly used in modern distilleries; more efficient than traditional worm tubs.'),
            _buildTermCard('Sherry', 'A fortified wine from Spain often used to season casks before whisky maturation.', 'Sherry casks impart rich, fruity, and nutty notes to whisky.'),
            _buildTermCard('Silent', 'Refers to a distillery that is not currently operational.', 'A silent distillery may reopen or remain closed indefinitely.'),
            _buildTermCard('Silent season', 'A scheduled maintenance period when distillation stops for cleaning and repairs.', 'Often occurs in summer months to prepare equipment for the next production run.'),
            _buildTermCard('Single cask', 'Whisky bottled from one individual cask without blending with others.', 'Each bottling is unique and often limited in number.'),
            _buildTermCard('Single grain whisky', 'Whisky made at a single distillery using grains other than 100% malted barley.', 'Typically distilled in column stills and used in blends.'),
            _buildTermCard('Single malt whisky', 'Whisky made at a single distillery using only malted barley.', 'Known for complexity and character; the foundation of many Scotch brands.'),
            _buildTermCard('Single pot still', 'An Irish whisky style made from a mash of malted and unmalted barley distilled in pot stills.', 'Unique to Ireland; produces spicy and creamy profiles.'),
            _buildTermCard('Sláinte', 'A Gaelic toast meaning "health," used when raising a glass.', 'Common in Ireland and Scotland as a traditional whisky salute.'),
            _buildTermCard('Small barrel', 'A cask smaller than standard size, used to intensify wood influence during aging.', 'Speeds up maturation; often used in experimental or craft whisky.'),
            _buildTermCard('Small batch', 'A whisky produced in limited quantities, often blended from a small number of casks.', 'Suggests craftsmanship and variation; lacks a legal definition.'),
            _buildTermCard('Solera', 'A maturation system where new spirit is blended into older casks in stages.', 'Common in Spanish sherry and used by some whisky producers for consistency.'),
            _buildTermCard('Sour mash', 'A process using a portion of previously fermented mash (backset) to start the next batch.', 'Helps regulate pH and improve fermentation consistency.'),
            _buildTermCard('Sourced', 'Refers to whisky acquired from another distillery for bottling or blending.', 'Transparency about sourcing varies by producer.'),
            _buildTermCard('Speyside', 'A renowned whisky-producing region in northeast Scotland.', 'Known for elegant, fruity, and floral single malts like The Glenlivet and Macallan.'),
            _buildTermCard('Spirit safe', 'A locked, glass-fronted device that allows distillers to monitor and direct the spirit during distillation.', 'Prevents unauthorized access to alcohol; used in Scotch whisky production.'),
            _buildTermCard('Spirit still', 'The second still in the pot distillation process, refining low wines into spirit.', 'Determines the quality and strength of the new make spirit.'),
            _buildTermCard('Still', 'A vessel used in the distillation of alcohol; typically copper in traditional whisky-making.', 'Includes pot stills and column stills, each producing different styles of spirit.'),
            _buildTermCard('Straight', 'A U.S. legal term for whisky aged at least two years and not blended with other spirits.', 'Applies to bourbon, rye, and other types under American regulations.'),
            _buildTermCard('Sweet mash', 'A process where only fresh water and grain are used for each mash, without backset.', 'Allows for unique fermentation characteristics compared to sour mash.'),
          ],
        );
      case 9: // Miscellaneous and Modern Terms
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTermCard('Tails', 'The final portion of the distillation run, containing heavier alcohols and compounds with strong flavors.', 'Often reused in subsequent distillations or discarded due to bitterness.'),
            _buildTermCard('Tennessee whiskey', 'A type of American whiskey produced in Tennessee that undergoes charcoal mellowing (Lincoln County Process) before aging.', 'Must meet legal requirements similar to bourbon, with additional filtering.'),
            _buildTermCard('Terroir', 'The unique environmental factors—such as soil, climate, and water—that influence the character of a whisky.', 'Often discussed in relation to single estate or regional styles.'),
            _buildTermCard('Thumper', 'An intermediate chamber between the pot still and condenser that allows redistillation.', 'Common in American craft distilling; enhances proof and purity.'),
            _buildTermCard('Triple-distilled', 'A spirit that has been distilled three times for increased purity and smoothness.', 'Signature of many Irish whiskeys like Jameson and Redbreast.'),
            _buildTermCard('Uisge beatha', 'The Gaelic term meaning "water of life," the origin of the word whisky.', 'Pronounced "oosh-kah bah-ha."'),
            _buildTermCard('Underback', 'A holding vessel beneath the mash tun that collects wort before it moves to the fermenter.', 'Critical for process timing and temperature control.'),
            _buildTermCard('Unmalted', 'Grain that has not gone through the malting process.', 'Used in single pot still whiskey and blended grain whisky.'),
            _buildTermCard('Valinch', 'A metal or glass tube used to extract whisky samples from a cask.', 'Often used during cask selection or warehouse tastings.'),
            _buildTermCard('Warehouse', 'A storage facility for whisky casks during maturation.', 'Design and location affect temperature, humidity, and flavor development.'),
            _buildTermCard('Wash', 'The low-alcohol beer-like liquid produced from fermented mash, ready for distillation.', 'Typically 6–10% ABV before entering the wash still.'),
            _buildTermCard('Wash still', 'The first still used in distillation, which transforms wash into low wines.', 'Removes solids and concentrates alcohol before final distillation.'),
            _buildTermCard('Washback', 'The vessel where fermentation occurs, turning wort into wash.', 'Can be made from wood or stainless steel.'),
            _buildTermCard('Wheat whiskey', 'American whiskey made with at least 51% wheat in the mashbill.', 'Known for soft, sweet, and smooth characteristics.'),
            _buildTermCard('Wheated bourbon', 'Bourbon in which wheat replaces rye as the secondary grain.', 'Produces a sweeter and smoother profile, as seen in brands like Maker\'s Mark.'),
            _buildTermCard('Whiskey', 'The general term for distilled grain spirit in Ireland and the U.S., spelled with an "e."', 'Spelling convention differentiates from "whisky" in Scotland and Canada.'),
            _buildTermCard('Whisky', 'The spelling used in Scotland, Canada, Japan, and other countries.', 'Indicates regional identity and heritage.'),
            _buildTermCard('Whisky thief', 'A tubular instrument used to draw samples from a cask.', 'Used during aging to evaluate whisky\'s progress.'),
            _buildTermCard('White dog', 'Clear, unaged whisky straight from the still.', 'Called "new make" in Scotland; bottled as-is in some U.S. craft distilleries.'),
            _buildTermCard('Worm tub', 'A traditional copper coil condenser submerged in cold water.', 'Produces a heavier, more sulfurous spirit than modern condensers.'),
            _buildTermCard('Wort', 'The sugary liquid extracted during mashing, ready for fermentation.', 'Clarity and composition of wort impact final spirit quality.'),
            _buildTermCard('Yeast', 'Microorganisms that convert sugar into alcohol and flavor compounds during fermentation.', 'Yeast strain selection greatly influences whisky\'s aroma and texture.'),
          ],
        );
      default:
        return Text(
          'More terms will be added soon for this category.',
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Poppins',
                color: Color(0xFFB0B0B0),
                fontSize: 14.0,
                fontStyle: FontStyle.italic,
              ),
        );
    }
  }

  Widget _buildTermCard(String term, String definition, String contextInfo) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Color(0x1A000000),
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(
          color: Color(0x40FFD700),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            term,
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Product Sans',
                  color: Color(0xFFFFD700),
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
          ),
          SizedBox(height: 8.0),
          Text(
            definition,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Poppins',
                  color: Color(0xFFF5F7FA),
                  fontSize: 14.0,
                ),
          ),
          SizedBox(height: 8.0),
          Container(
            padding: EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: Color(0x1AFFD700),
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lightbulb_outline,
                  color: Color(0xFFFFD700),
                  size: 16.0,
                ),
                SizedBox(width: 8.0),
                Expanded(
                  child: Text(
                    contextInfo,
                    style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'Poppins',
                          color: Color(0xFFB0B0B0),
                          fontSize: 12.0,
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
