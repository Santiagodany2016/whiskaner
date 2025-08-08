class CigarPairing {
  final String whiskyName;
  final String cigarName;
  final String occasion;
  final List<String> sharedNotes;
  final String whyItWorks;

  CigarPairing({
    required this.whiskyName,
    required this.cigarName,
    required this.occasion,
    required this.sharedNotes,
    required this.whyItWorks,
  });
}

class CigarType {
  final String name;
  final String format;
  final String strengthLevel;
  final List<String> commonNotes;
  final String suggestedPairing;
  final String categoryTag;

  CigarType({
    required this.name,
    required this.format,
    required this.strengthLevel,
    required this.commonNotes,
    required this.suggestedPairing,
    required this.categoryTag,
  });
}

class CigarRitual {
  final String title;
  final String description;

  CigarRitual({
    required this.title,
    required this.description,
  });
}

class TobaccoChapter {
  final String title;
  final String introduction;
  final List<String> coreConcepts;
  final String practicalInsight;
  final String whiskyConnection;
  final String didYouKnow;
  final List<String> summaryTakeaways;
  final List<String> tags;

  TobaccoChapter({
    required this.title,
    required this.introduction,
    required this.coreConcepts,
    required this.practicalInsight,
    required this.whiskyConnection,
    required this.didYouKnow,
    required this.summaryTakeaways,
    required this.tags,
  });
}

class CigarSection {
  final String name;
  final String emoji;
  final String tag;
  final List<dynamic>
      items; // Can contain CigarPairing, CigarType, or CigarRitual

  CigarSection({
    required this.name,
    required this.emoji,
    required this.tag,
    required this.items,
  });

  static List<CigarSection> getAllSections() {
    return [
      // Featured Pairings Section
      CigarSection(
        name: 'Featured Pairings',
        emoji: '🧷',
        tag: '#pairings',
        items: [
          CigarPairing(
            whiskyName: 'Lagavulin 16',
            cigarName: 'Cohiba Robusto',
            occasion: 'Evening Reflection',
            sharedNotes: ['Smoky', 'earthy', 'leather', 'sea salt'],
            whyItWorks:
                'Lagavulin 16\'s bold, peaty profile matches beautifully with the rich, complex flavors of the Cohiba Robusto. Both deliver earthy notes with deep intensity, perfect for quiet contemplation. The cigar\'s creamy draw helps mellow the whisky\'s medicinal edge, resulting in a balanced, introspective pairing ideal for a slow evening alone or a fireside chat.',
          ),
          CigarPairing(
            whiskyName: 'Glenlivet 12',
            cigarName: 'Montecristo No. 4',
            occasion: 'Casual Social Gathering',
            sharedNotes: ['Vanilla', 'almond', 'oak', 'light spice'],
            whyItWorks:
                'The Glenlivet 12 offers a gentle fruity freshness that pairs well with the medium-bodied Montecristo No. 4. This combination is excellent for introducing newcomers to both whisky and cigars. Its harmonious balance allows the palate to enjoy subtle sweetness and nuttiness without overwhelming the senses. A great match for garden parties or rooftop evenings.',
          ),
          CigarPairing(
            whiskyName: 'Bulleit Bourbon',
            cigarName: 'Arturo Fuente Hemingway Short Story',
            occasion: 'Afternoon Relaxation',
            sharedNotes: ['Caramel', 'spice', 'cedar', 'honey'],
            whyItWorks:
                'Bulleit Bourbon\'s spicy, caramel base enhances the cedar and honey tones of the Hemingway Short Story. This is a smooth, accessible pairing, ideal for a sunny afternoon break. The cigar\'s smaller format complements the bourbon\'s robust kick without overstaying its welcome. A short, satisfying indulgence.',
          ),
          CigarPairing(
            whiskyName: 'Macallan 18',
            cigarName: 'Davidoff Nicaragua Toro',
            occasion: 'Celebratory Dinner',
            sharedNotes: ['Dried fruit', 'dark chocolate', 'pepper', 'oak'],
            whyItWorks:
                'An opulent pairing. Macallan 18\'s rich sherry cask sweetness and hints of spice play beautifully against the peppery intensity of the Davidoff Nicaragua. This combo delivers waves of depth—dried fruits, chocolate, wood—perfect for ending a celebratory meal in style. Elegant, luxurious, and deeply satisfying.',
          ),
          CigarPairing(
            whiskyName: 'Ardbeg Uigeadail',
            cigarName: 'Padron 1964 Anniversary Maduro',
            occasion: 'Winter Night',
            sharedNotes: ['Smoke', 'molasses', 'cocoa', 'espresso'],
            whyItWorks:
                'This is a full-bodied power pairing. The intense peat smoke and dark sweetness of the Ardbeg Uigeadail complements the bold, chocolatey character of the Padron 1964 Maduro. Rich, warm, and enveloping—ideal for cold nights and heavy conversations. Expect lingering finish and intense satisfaction.',
          ),
          CigarPairing(
            whiskyName: 'Redbreast 12',
            cigarName: 'Oliva Serie V Melanio Figurado',
            occasion: 'Autumn Sunset',
            sharedNotes: ['Spice', 'apple', 'nutmeg', 'toasted wood'],
            whyItWorks:
                'Redbreast\'s luscious pot-still character and orchard fruit notes shine next to the spicy elegance of the Oliva Melanio. This pairing evokes the essence of fall—comforting, flavorful, and textured. Sip and puff slowly as the sun sets, savoring the harmony of baked apple and cedar warmth.',
          ),
          CigarPairing(
            whiskyName: 'Balvenie DoubleWood 12',
            cigarName: 'Romeo y Julieta Wide Churchill',
            occasion: 'Friendly Dinner',
            sharedNotes: ['Honey', 'dried fruits', 'nutty', 'floral'],
            whyItWorks:
                'Balvenie\'s soft sherry warmth and honeyed layers marry wonderfully with the easygoing Romeo y Julieta Churchill. Both are approachable, rounded, and slightly sweet. It\'s a pairing that doesn\'t ask for attention, but rewards it nonetheless. Ideal for conversation over dinner with close friends.',
          ),
          CigarPairing(
            whiskyName: 'Highland Park 12',
            cigarName: 'La Flor Dominicana Double Ligero',
            occasion: 'Bold Flavor Exploration',
            sharedNotes: ['Peat', 'cinnamon', 'raisin', 'leather'],
            whyItWorks:
                'This is a daring match. Highland Park\'s balance of smoke and honey complements the muscular power of the Double Ligero. The combo is spicy, intense, and not for beginners—perfect for experienced palates who enjoy flavor battles and fire. Ideal after a steak dinner.',
          ),
          CigarPairing(
            whiskyName: 'Elijah Craig Small Batch',
            cigarName: 'My Father Le Bijou 1922',
            occasion: 'Evening Wind-Down',
            sharedNotes: ['Vanilla', 'baking spice', 'cocoa', 'espresso'],
            whyItWorks:
                'A warm embrace in flavor form. Elijah Craig\'s vanilla and oak base supports the dark, aromatic richness of the Le Bijou 1922. This is a soothing, slow-paced pairing made for moments of deep exhale. Pairs especially well with soft jazz or silence.',
          ),
          CigarPairing(
            whiskyName: 'Oban 14',
            cigarName: 'Ashton VSG Illusion',
            occasion: 'Late-Night Reflection',
            sharedNotes: ['Brine', 'orange peel', 'cedar', 'toast'],
            whyItWorks:
                'Oban 14\'s coastal fruitiness and gentle salt edge meet the complex cedar-and-pepper profile of the Ashton VSG. It\'s a thoughtful combination for late nights. Neither dominates, both dance—a mature, reflective pairing to accompany deep thoughts or soft company.',
          ),
        ],
      ),

      // Types of Cigars Section
      CigarSection(
        name: 'Types of Cigars',
        emoji: '📚',
        tag: '#types',
        items: [
          CigarType(
            name: 'Petit Corona',
            format: 'Small and quick',
            strengthLevel: 'Mild to Medium',
            commonNotes: ['Cream', 'cedar', 'floral'],
            suggestedPairing: 'Light whiskies or citrus-forward cocktails',
            categoryTag: 'compact',
          ),
          CigarType(
            name: 'Robusto',
            format: 'Short and thick',
            strengthLevel: 'Medium to Full',
            commonNotes: ['Nutty', 'earthy', 'pepper'],
            suggestedPairing: 'Bourbon or Speyside scotch',
            categoryTag: 'classic',
          ),
          CigarType(
            name: 'Churchill',
            format: 'Long and elegant',
            strengthLevel: 'Medium',
            commonNotes: ['Leather', 'toast', 'mild spice'],
            suggestedPairing: 'Aged Highland whisky',
            categoryTag: 'long_smoke',
          ),
          CigarType(
            name: 'Torpedo',
            format: 'Tapered head',
            strengthLevel: 'Medium to Full',
            commonNotes: ['Spice', 'cocoa', 'oak'],
            suggestedPairing: 'Rich single malts or smoky blends',
            categoryTag: 'shaped',
          ),
          CigarType(
            name: 'Panetela',
            format: 'Thin and long',
            strengthLevel: 'Mild',
            commonNotes: ['Citrus', 'herbs', 'vanilla'],
            suggestedPairing: 'Irish whiskey or floral gin-based drinks',
            categoryTag: 'elegant',
          ),
          CigarType(
            name: 'Cigarillo',
            format: 'Very small format',
            strengthLevel: 'Mild to Medium',
            commonNotes: ['Quick burst of spice or sweet tobacco'],
            suggestedPairing: 'Whisky highball or Old Fashioned',
            categoryTag: 'compact',
          ),
          CigarType(
            name: 'Double Corona',
            format: 'Very long smoke',
            strengthLevel: 'Medium',
            commonNotes: ['Wood', 'honey', 'bread'],
            suggestedPairing: 'Smooth Highland or Japanese whisky',
            categoryTag: 'long_smoke',
          ),
          CigarType(
            name: 'Belicoso',
            format: 'Short torpedo style',
            strengthLevel: 'Medium to Full',
            commonNotes: ['Dark fruit', 'spice', 'roasted nuts'],
            suggestedPairing: 'Islay whisky or strong bourbon',
            categoryTag: 'shaped',
          ),
          CigarType(
            name: 'Lancero',
            format: 'Slender and refined',
            strengthLevel: 'Mild to Medium',
            commonNotes: ['Coffee', 'cream', 'gentle spice'],
            suggestedPairing: 'Delicate blends or low-peat whiskies',
            categoryTag: 'elegant',
          ),
          CigarType(
            name: 'Perfecto',
            format: 'Bulged and tapered at both ends',
            strengthLevel: 'Medium',
            commonNotes: ['Sweet spice', 'wood', 'cocoa'],
            suggestedPairing: 'Balanced bourbon or Speyside whisky',
            categoryTag: 'shaped',
          ),
        ],
      ),

      // Rituals & Etiquette Section
      CigarSection(
        name: 'Rituals & Etiquette',
        emoji: '🕯️',
        tag: '#rituals',
        items: [
          CigarRitual(
            title: 'Choosing the Right Moment',
            description:
                'Cigars are meant for slow enjoyment. Pick a time when you can fully relax—after a good meal, during sunset, or at the end of a long day. The moment you choose influences your perception of flavor and aroma.',
          ),
          CigarRitual(
            title: 'Observing the Cigar',
            description:
                'Before lighting, take a moment to admire the construction. Look at the wrapper\'s color and texture. Gently squeeze it to feel for even firmness. This appreciation builds connection to the craftsmanship.',
          ),
          CigarRitual(
            title: 'Cutting with Care',
            description:
                'Use a sharp cigar cutter to make a clean cut just above the cap line. Avoid crushing or biting the cigar—it affects airflow and ruins the draw. A precise cut ensures the best smoking experience.',
          ),
          CigarRitual(
            title: 'Toasting the Foot',
            description:
                'Hold the cigar near the flame (but not in it) and rotate slowly to toast the foot. This helps prime the cigar and allows for an even burn once you draw. It\'s like warming up an instrument before a performance.',
          ),
          CigarRitual(
            title: 'Lighting Gently',
            description:
                'After toasting, light the cigar by drawing slowly while rotating. Use wooden matches or a butane lighter to avoid chemical flavors. Never rush—starting slow enhances aroma and sets the tone.',
          ),
          CigarRitual(
            title: 'Savoring the Draw',
            description:
                'Take small, spaced puffs. Don\'t inhale. Let the smoke rest in your mouth so your taste buds can absorb the flavors. Like sipping whisky, patience reveals the cigar\'s depth.',
          ),
          CigarRitual(
            title: 'Respecting the Burn',
            description:
                'Don\'t tap the ash like a cigarette. Let it build naturally—it acts as insulation and helps preserve flavor. A long ash is a sign of good construction and skilled smoking.',
          ),
          CigarRitual(
            title: 'Pairing Thoughtfully',
            description:
                'Choose drinks that complement—not overpower—the cigar. Whisky is a classic, but coffee, port wine, or aged rum can enhance the experience. Think of pairing as a conversation between flavors.',
          ),
          CigarRitual(
            title: 'Knowing When to End',
            description:
                'Most cigars are best enjoyed to the final third. Stop when the flavors become bitter or too hot. It\'s okay to leave the nub—better to end on a high note than push through unpleasantness.',
          ),
          CigarRitual(
            title: 'Reflecting & Respecting',
            description:
                'Cigars invite mindfulness. After smoking, reflect on what you enjoyed. Clean your space, thank the moment, and share your experience. It\'s more than a habit—it\'s a lifestyle of appreciation.',
          ),
        ],
      ),

      // Tobacco Academy Section
      CigarSection(
        name: 'Tobacco Academy',
        emoji: '📖',
        tag: '#academy',
        items: [
          TobaccoChapter(
            title: 'The History of Tobacco',
            introduction:
                'Before there was fire in your glass, there was fire in the leaf. Tobacco has a long and winding past—woven into rituals, rebellion, and refinement. It has danced through empires, crossed oceans, and found its place beside whisky in quiet, smoke-filled rooms.',
            coreConcepts: [
              'Where It All Began: Tobacco is native to the Americas. Indigenous cultures used it in spiritual ceremonies long before Europeans arrived. More than a crop—it was a symbol, an offering, a connection to the divine.',
              'The Age of Sail: In the 1500s, European explorers brought tobacco to the Old World. It became a global sensation—first medicinal, then recreational. Its popularity sparked trade routes, fortunes, and even wars.',
              'From Pipe to Premium: Cigars emerged in the Caribbean, especially Cuba. By the 1800s, cigar smoking was associated with status, power, and style. The modern cigar became a cultural icon—refined, slow-burning, and full of meaning.'
            ],
            practicalInsight:
                'When you enjoy a cigar today, you\'re connecting with centuries of tradition. It\'s not just smoke—it\'s history in your hand. Pairing that with a good whisky? That\'s a timeless conversation between two ancient crafts.',
            whiskyConnection:
                'Both tobacco and whisky are aged, fermented, and influenced by terroir. They\'re born from the earth but elevated by human hands. Enjoying them together means respecting origin, craft, and story.',
            didYouKnow:
                'The word "tobacco" likely comes from the Taíno word tabaco, referring to the roll or pipe used to inhale it—not the plant itself.',
            summaryTakeaways: [
              'Tobacco has spiritual and cultural roots',
              'It traveled the world and became a global symbol',
              'Cigars are more than luxury—they are legacy',
              'The best cigars, like whisky, are crafted over time'
            ],
            tags: ['history', 'origins', 'cultural_legacy'],
          ),
          TobaccoChapter(
            title: 'How Premium Cigars Are Made',
            introduction:
                'Ever wonder what makes a premium cigar feel so different from a mass-produced stick? It\'s not just the price tag—it\'s the process. From seed to smoke, a real cigar takes years, craftsmanship, and care. This chapter walks you through the journey of a cigar before it ever touches a flame.',
            coreConcepts: [
              'The Tobacco Life Cycle: It starts with seeds grown in rich, tropical soil. Leaves are sun-grown or shade-grown depending on the desired flavor and wrapper type. After harvest, the leaves are fermented naturally—sometimes for up to 2 years.',
              'Fermentation & Aging: Fermentation reduces bitterness and enhances aroma. Leaves are stacked in piles called pilones, generating natural heat. Aged leaves (up to 5+ years) are smoother and richer—just like whisky.',
              'The Art of Rolling: Cigars are rolled by hand in entubado or accordion style for better draw. Each cigar has 3 main parts: Filler (the core blend), Binder (holds the filler together), Wrapper (the outer leaf that defines character).',
              'Quality Control: Every cigar is inspected, weighed, and tested by master rollers. Imperfections don\'t make the cut. The best cigars are draw-tested to ensure perfect airflow.'
            ],
            practicalInsight:
                'Next time you hold a premium cigar, know that dozens of hands have shaped it, years of waiting made it smooth, and it\'s not just tobacco—it\'s legacy rolled with intention.',
            whiskyConnection:
                'Just like whisky barrels, tobacco leaves are aged, not rushed. The fermentation in both brings out complexity. A great cigar enhances the patience and depth of a good dram.',
            didYouKnow:
                'A single skilled torcedor (cigar roller) can roll up to 100 cigars a day—each by hand, without machines.',
            summaryTakeaways: [
              'Premium cigars take years to make',
              'The process includes fermenting, aging, and hand-rolling',
              'Quality is checked at every stage',
              'It\'s a work of art that mirrors the making of fine whisky'
            ],
            tags: ['production', 'craftsmanship', 'premium_process'],
          ),
          TobaccoChapter(
            title: 'Understanding Tobacco Leaf Types',
            introduction:
                'Not all tobacco is created equal. The flavor, aroma, burn rate, and even the color of a cigar are shaped by the type of tobacco leaf used—and how it\'s grown, fermented, and aged. Learning about tobacco leaves is like learning the malt types in whisky: it unlocks your ability to choose better.',
            coreConcepts: [
              'The Three Main Parts: Wrapper (Capa) - the outermost leaf, delivers most flavor and aesthetic. Binder (Capote) - holds the filler together, chosen for structure. Filler (Tripa) - the blend of inner leaves, determines strength and complexity.',
              'Common Leaf Types: Corojo (spicy and earthy), Connecticut Shade (mild and creamy), Habano (rich and peppery), Maduro (dark, sweet, oily from extended fermentation), Sumatra (subtle sweetness with spicy backbone).',
              'Leaf Position Matters: Ligero (top leaves, strongest), Seco (middle leaves, mild and aromatic), Volado (bottom leaves, low flavor but great combustion).'
            ],
            practicalInsight:
                'Wrappers are like the cover of a book—what draws you in. Fillers are the story—what keeps you engaged. Start with Connecticut Shade or Habano if you\'re new. They\'re friendly yet flavorful.',
            whiskyConnection:
                'Bold cigars (like Maduros) pair well with peated or sherry-cask whiskies. Lighter cigars match beautifully with floral Highland drams or Japanese whisky.',
            didYouKnow:
                'Some Maduro wrappers are naturally fermented for up to 3 years, not dyed or painted, despite their dark color.',
            summaryTakeaways: [
              'Cigar leaves serve different roles: wrapper, binder, filler',
              'Leaf type and origin shape flavor and intensity',
              'Knowing your leaves = choosing better smokes'
            ],
            tags: ['leaf_types', 'wrapper_vs_filler', 'tobacco_basics'],
          ),
          TobaccoChapter(
            title: 'The Art Behind Cigar Bands',
            introduction:
                'That tiny ring of paper wrapped around your cigar? It\'s not just decoration. It\'s history, identity, and storytelling—all rolled into one. Let\'s decode the cigar band, the unsung icon of cigar culture.',
            coreConcepts: [
              'What Is a Cigar Band: A small decorative band wrapped around the head or upper third of the cigar. Usually made of embossed paper or foil. Printed with logos, brand names, crests, and sometimes even gold leaf.',
              'A Brief History: Rumor says Spanish nobles in the 1800s requested bands to keep their gloves clean. Others credit Gustave Bock for inventing them as brand identifiers. By the early 1900s, bands became essential branding elements.',
              'Design & Identity: Bands reflect heritage and prestige. Cuban brands feature royal seals and national emblems. Boutique cigars use modern, minimal styles. Like a whisky label, it tells you what to expect.',
              'When to Remove It: Wait until the cigar warms up. The heat loosens the adhesive so you don\'t tear the wrapper. Gently twist and slide it off after 5–10 minutes.'
            ],
            practicalInsight:
                'Don\'t judge a cigar only by its band—but don\'t ignore it either. It\'s your first clue to the cigar\'s story. Save your favorite bands like whisky corks—it\'s a journal of flavors you\'ve explored.',
            whiskyConnection:
                'Just as whisky labels speak of distillery, age, and finish—bands whisper of tobacco lineage. A beautiful band elevates the ritual, making each cigar feel intentional, not accidental.',
            didYouKnow:
                'Some rare cigar bands from the 1800s are now worth thousands of dollars among collectors.',
            summaryTakeaways: [
              'Cigar bands blend function and art',
              'They carry history, branding, and signals of quality',
              'Removing them properly preserves the wrapper'
            ],
            tags: ['bands', 'cigar_design', 'branding'],
          ),
          TobaccoChapter(
            title: 'Starting Your Cigar Collection',
            introduction:
                'So you\'ve had a few cigars you really liked... Maybe even paired them with your favorite whisky. Now you\'re thinking, "Should I start a collection?" This chapter is your simple guide to starting a cigar stash you\'ll be proud to age, share, and enjoy.',
            coreConcepts: [
              'Why Collect Cigars: Cigars age like fine wine or whisky. Aged cigars become smoother, richer, and more complex. You\'ll always have the right smoke for the right moment.',
              'Storage Basics: Invest in a humidor—a sealed box that keeps cigars fresh. Ideal conditions: Humidity 65%–70%, Temperature 65°F–70°F. Avoid the fridge! It dries out the tobacco.',
              'Starting Small: Buy 3 to 5 cigars of different strengths and origins. Note the wrapper type, size and shape, and country of origin.',
              'Keep a Smoke Journal: Track what you like and don\'t. Note the flavor, strength, pairing success, and burn quality. This helps refine your taste, just like with whisky tasting.'
            ],
            practicalInsight:
                'Don\'t chase hype—buy what you enjoy. Organize by occasion (casual vs. celebration), pairing (smoky whisky vs. bourbon), and strength (mild to full).',
            whiskyConnection:
                'Having a stocked humidor means you\'re always ready for that dram. Match lighter cigars with floral Speysides. Save bold sticks for smoky Islays or high-proof bourbons.',
            didYouKnow:
                'Some cigar collectors age their cigars for 10+ years, rotating stock just like whisky barrels.',
            summaryTakeaways: [
              'Start with a small, diverse selection',
              'Use a humidor to store them properly',
              'Journal your smokes and explore with intention',
              'Match cigars to your whisky shelf like a sommelier'
            ],
            tags: ['collector_tips', 'humidor', 'aging'],
          ),
          TobaccoChapter(
            title: 'Cigars vs. Cigarillos',
            introduction:
                'You\'ve probably seen them at convenience stores—small, thin, sometimes flavored. They look like cigars... but are they? This chapter clears up the confusion between cigars and cigarillos, so you can choose wisely based on mood, moment, or pairing.',
            coreConcepts: [
              'What Is a Cigar: Hand-rolled, made with whole long-leaf tobacco, burns slowly and evenly, designed for full-bodied nuanced flavor, often stored in humidors and paired with premium spirits.',
              'What Is a Cigarillo: Machine-made or hand-rolled mini cigars, uses chopped or short filler tobacco, burns faster and hotter, typically milder or artificially flavored, no cutting required.',
              'The Experience: Cigars burn 30–90 mins with rich, complex flavor and high ritual factor. Cigarillos burn 5–15 mins with mild, sometimes synthetic flavor and low ritual factor.'
            ],
            practicalInsight:
                'Choose cigars for quiet evenings, rituals, and thoughtful pairings. Choose cigarillos for short breaks, casual sessions, or on-the-go smoking. You don\'t have to pick sides—just pick moments.',
            whiskyConnection:
                'Cigarillos usually don\'t pair well with high-end whisky—they lack depth. But a mellow, flavored cigarillo can enhance a young bourbon or low-proof rye.',
            didYouKnow:
                'Some high-quality cigarillos are rolled with aged wrappers for a more premium experience—but they\'re rare.',
            summaryTakeaways: [
              'Cigars are slow, layered, and ceremonial',
              'Cigarillos are quick, convenient, and casual',
              'Use both depending on your time and mood'
            ],
            tags: ['comparison', 'cigarillos', 'choosing_cigars'],
          ),
          TobaccoChapter(
            title: 'Factory vs. Artisan Cigar Shapes',
            introduction:
                'They\'re all brown, they\'re all rolled... but not all cigars are shaped alike. The shape of a cigar isn\'t just aesthetic—it affects burn rate, draw, and even flavor delivery. Let\'s explore the difference between factory-standard vitolas and artisan-crafted shapes.',
            coreConcepts: [
              'What Is a Vitola: The size and shape of a cigar. Includes length (in inches), ring gauge (diameter in 64ths of an inch), and profile (straight, tapered, round, box-pressed).',
              'Factory Shapes: Robusto (5" × 50), Toro (6" × 52), Churchill (7" × 48), Corona (5.5" × 42), Panetela (6" × 38). These are mass-produced and widely available.',
              'Artisan Shapes (Figurados): Hand-rolled into special shapes by skilled rollers. Examples: Torpedo (tapered head), Belicoso (short torpedo), Perfecto (bulbous middle), Salomon (large and theatrical).'
            ],
            practicalInsight:
                'Straight cigars (parejos) = predictable burn. Figurado cigars = unique transitions and draw complexity. Try both to find what suits your palate and ritual.',
            whiskyConnection:
                'Long, thin cigars concentrate flavor—great with complex aged Scotch. Box-pressed cigars burn cooler—nice with bold bourbons.',
            didYouKnow:
                'A "ring gauge" of 64 means the cigar is exactly 1 inch thick. A 50 ring gauge = 50/64 inch in diameter.',
            summaryTakeaways: [
              'Shape affects burn, draw, and mouthfeel',
              'Factory vitolas are accessible; artisan shapes are expressive',
              'Don\'t smoke just by size—explore by experience'
            ],
            tags: ['vitola', 'shape_types', 'artisan_vs_factory'],
          ),
          TobaccoChapter(
            title: 'How to Spot Fake Cigars',
            introduction:
                'You\'ve just landed in Havana. A local offers you a box of Cohibas at half the price. Tempting, right? But here\'s the truth: fake cigars are everywhere—and even seasoned smokers get fooled. This chapter teaches you how to spot fakes and protect your smoke ritual.',
            coreConcepts: [
              'Why Fake Cigars Exist: High demand + luxury status = black market. Counterfeits are common in tourist-heavy areas. Fake cigars often use poor-quality filler and construction.',
              'Red Flags - Packaging: Flimsy boxes or faded print, misspelled words or low-quality stickers, lack of government seals (especially for Cubans).',
              'Red Flags - The Cigar: Uneven coloring or excessive veins on wrapper, loose or bumpy rolling, strong glue odor or uneven foot.',
              'Red Flags - The Deal: If it\'s too cheap to be true—it is. Authentic cigars are rarely discounted significantly.',
              'Cuban-Specific Tips: Real Cuban cigars have serial-coded tax stamp, Habanos warranty seal, and factory code and date stamp underneath the box.'
            ],
            practicalInsight:
                'Buy from authorized retailers—online or brick-and-mortar. Check box codes online for authenticity. Avoid buying cigars from street vendors, taxis, or hotel "connections."',
            whiskyConnection:
                'Fake cigars ruin the ritual of whisky pairing. You\'re putting a handcrafted dram next to a rolled lie. Don\'t compromise the moment—invest in the real thing.',
            didYouKnow:
                'Some high-end humidors now include QR code authentication systems to verify cigar origin.',
            summaryTakeaways: [
              'Fake cigars are common—especially in tourist zones',
              'Look for packaging flaws, construction issues, and suspicious pricing',
              'Trust your sources. Respect your ritual.'
            ],
            tags: ['authenticity', 'fake_cigars', 'buyer_tips'],
          ),
          TobaccoChapter(
            title: 'How Climate Affects Tobacco Flavor',
            introduction:
                'In whisky, we talk about terroir—how soil, water, and weather shape the spirit. Tobacco is no different. The climate where a tobacco leaf grows changes everything: color, burn, strength, sweetness. Let\'s explore how geography becomes flavor.',
            coreConcepts: [
              'Sun-Grown vs. Shade-Grown: Sun-grown tobacco (direct sunlight, thicker leaves, bolder flavor, rich in oils and nicotine) vs. Shade-grown tobacco (under cloth canopies, thinner leaves, smoother texture, milder and elegant).',
              'Climate Zones & Flavor Profiles: Cuba (humid and mineral-rich soil = earthy, creamy, balanced), Dominican Republic (steady tropical sun = spicy, smooth, nutty), Nicaragua (volcanic soil, dry air = bold, peppery, full-bodied), Honduras (humid valleys = woody, leathery, rustic), Ecuador (cloudy, high-altitude farms = mild wrappers with delicate aroma).'
            ],
            practicalInsight:
                'Want something bold? Try Nicaraguan tobacco. Prefer smooth and nutty? Dominican is your friend. Mixing origins (in filler blends) adds complexity—just like blending malts in whisky.',
            whiskyConnection:
                'Like whisky, tobacco\'s origin shapes identity. Pair bold Nicaraguan cigars with peaty Islays. Match creamy Dominican cigars with sherry-cask Speysides.',
            didYouKnow:
                'Some of the most prized tobacco grows in volcanic ash soil—rich in minerals, like the best vineyards or barley farms.',
            summaryTakeaways: [
              'Climate and geography shape tobacco flavor',
              'Sun vs. shade matters',
              'Knowing origins = better pairings and smarter choices'
            ],
            tags: ['terroir', 'climate', 'tobacco_regions'],
          ),
          TobaccoChapter(
            title: 'Traveling with Cigars',
            introduction:
                'You\'ve packed your whisky, your passport, and maybe your best lighter. But how do you travel with cigars—without ruining them? Whether it\'s a weekend road trip or an international flight, here\'s how to bring your smokes safely wherever you roam.',
            coreConcepts: [
              'Humidity Is Everything: Cigars are sensitive to dry air and big temperature swings. Aim for 65–70% humidity even on the go. Dry cigars crack. Over-humidified cigars swell and taste sour.',
              'Travel Gear: Travel Humidor (hard case with foam padding, holds 2–10 cigars, built-in humidifier), Cigar Tube (metal or plastic, fits 1–2 cigars), Cigar Bag (Ziploc-style with built-in humidification).',
              'Flying with Cigars: Allowed in both carry-on and checked luggage. Lighters and cutters: Soft flame lighters usually okay in carry-on, torch lighters best in checked baggage.',
              'Temperature Caution: Don\'t leave cigars in a hot car or exposed to sun. Temperature shock can cause wrapper splits or bitter taste.'
            ],
            practicalInsight:
                'Always travel with one or two known favorites. Pack a variety for flexibility—mild, bold, celebratory. Keep accessories (cutter, matches) in a pouch.',
            whiskyConnection:
                'A great cigar in a new place feels even better with a familiar whisky. Travel-sized whisky bottles make pairing on-the-go easy and special.',
            didYouKnow:
                'Some travel humidors are waterproof and can float—perfect for boats, hikes, or outdoor adventures.',
            summaryTakeaways: [
              'Keep cigars protected and humidified',
              'Use travel cases or bags designed for tobacco',
              'Check flight rules for cutters and lighters',
              'Travel ready, smoke smart'
            ],
            tags: ['travel', 'cigar_safety', 'humidification'],
          ),
        ],
      ),
    ];
  }
}
