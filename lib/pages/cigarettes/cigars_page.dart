import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '../whiskaner_academy/whiskaner_academy_page.dart';
import '../../components/academy_app_bar_button_compact.dart';
import 'cigar_model.dart';

class CigarsPage extends StatefulWidget {
  const CigarsPage({Key? key}) : super(key: key);

  @override
  State<CigarsPage> createState() => _CigarsPageState();
}

class _CigarsPageState extends State<CigarsPage> {
  List<CigarSection> sections = [];
  int currentSectionIndex = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    sections = CigarSection.getAllSections();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(int sectionIndex) {
    setState(() {
      currentSectionIndex = sectionIndex;
    });
  }

  void _goToNextSection() {
    if (currentSectionIndex < sections.length - 1) {
      setState(() {
        currentSectionIndex++;
      });
    }
  }

  void _goToPreviousSection() {
    if (currentSectionIndex > 0) {
      setState(() {
        currentSectionIndex--;
      });
    }
  }

  Widget _buildSectionFilterChips() {
    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Text(
            'Cigar Sections',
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
              children: sections.asMap().entries.map((entry) {
                int index = entry.key;
                CigarSection section = entry.value;
                bool isSelected = index == currentSectionIndex;

                return Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => _scrollToSection(index),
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
                            section.emoji,
                            style: TextStyle(fontSize: 16),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            section.name,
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

  Widget _buildPairingCard(CigarPairing pairing) {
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${pairing.whiskyName} × ${pairing.cigarName}',
              style: TextStyle(
                color: Color(0xFFF5F7FA),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '🎯 ${pairing.occasion}',
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        iconColor: Color(0xFFD4AF37),
        collapsedIconColor: Color(0xFFD4AF37),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Whisky & Cigar
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0x40D4AF37),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '🥃 Whisky:',
                              style: TextStyle(
                                color: Color(0xFFD4AF37),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              pairing.whiskyName,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0x40D4AF37),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '🚬 Cigar:',
                              style: TextStyle(
                                color: Color(0xFFD4AF37),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              pairing.cigarName,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Shared Notes
                Text(
                  '👃 Shared Notes:',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: pairing.sharedNotes
                      .map((note) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Color(0x20D4AF37),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Color(0x60D4AF37)),
                            ),
                            child: Text(
                              note,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 10,
                              ),
                            ),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 12),

                // Why It Works
                Text(
                  '📝 Why It Works:',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  pairing.whyItWorks,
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
    );
  }

  Widget _buildCigarTypeCard(CigarType cigarType) {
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '🚬 ${cigarType.name}',
              style: TextStyle(
                color: Color(0xFFF5F7FA),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              cigarType.format,
              style: TextStyle(
                color: Color(0xFFD4AF37),
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
        iconColor: Color(0xFFD4AF37),
        collapsedIconColor: Color(0xFFD4AF37),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Format & Strength
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0x40D4AF37),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '📏 Format:',
                              style: TextStyle(
                                color: Color(0xFFD4AF37),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              cigarType.format,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Color(0x40D4AF37),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '💪 Strength:',
                              style: TextStyle(
                                color: Color(0xFFD4AF37),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              cigarType.strengthLevel,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Common Notes
                Text(
                  '👃 Common Notes:',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: cigarType.commonNotes
                      .map((note) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Color(0x20D4AF37),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Color(0x60D4AF37)),
                            ),
                            child: Text(
                              note,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 10,
                              ),
                            ),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 12),

                // Suggested Pairing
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
                        '🥃 Suggested Pairing:',
                        style: TextStyle(
                          color: Color(0xFFD4AF37),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        cigarType.suggestedPairing,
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

  Widget _buildRitualCard(CigarRitual ritual) {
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
          ritual.title,
          style: TextStyle(
            color: Color(0xFFF5F7FA),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconColor: Color(0xFFD4AF37),
        collapsedIconColor: Color(0xFFD4AF37),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              ritual.description,
              style: TextStyle(
                color: Color(0xFFF5F7FA),
                fontSize: 12,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTobaccoChapterCard(TobaccoChapter chapter) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Color(0xE3121111),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFD4AF37), width: 1.5),
        boxShadow: [
          BoxShadow(
            blurRadius: 8.0,
            color: Color(0x40C2801B),
            offset: Offset(0.0, 4.0),
            spreadRadius: 1.0,
          )
        ],
      ),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        childrenPadding: const EdgeInsets.all(0),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0x40D4AF37),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '📖',
                style: TextStyle(fontSize: 20),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chapter.title,
                    style: TextStyle(
                      color: Color(0xFFF5F7FA),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 4,
                    children: chapter.tags
                        .map((tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Color(0x30D4AF37),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '#$tag',
                                style: TextStyle(
                                  color: Color(0xFFD4AF37),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
        iconColor: Color(0xFFD4AF37),
        collapsedIconColor: Color(0xFFD4AF37),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Introduction
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0x20D4AF37),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0x40D4AF37)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.lightbulb_outline,
                            color: Color(0xFFD4AF37),
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Introduction',
                            style: TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        chapter.introduction,
                        style: TextStyle(
                          color: Color(0xFFF5F7FA),
                          fontSize: 14,
                          height: 1.6,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Core Concepts
                Text(
                  '🧠 Core Concepts',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...chapter.coreConcepts.asMap().entries.map((entry) {
                  int index = entry.key;
                  String concept = entry.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0x15D4AF37),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0x30D4AF37)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Color(0xFFD4AF37),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            concept,
                            style: TextStyle(
                              color: Color(0xFFF5F7FA),
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                const SizedBox(height: 20),

                // Practical Insight
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0x30D4AF37),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0x60D4AF37)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.tips_and_updates,
                            color: Color(0xFFD4AF37),
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Practical Insight',
                            style: TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        chapter.practicalInsight,
                        style: TextStyle(
                          color: Color(0xFFF5F7FA),
                          fontSize: 14,
                          height: 1.6,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Whisky Connection
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0x20D4AF37),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0x40D4AF37)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '🥂',
                            style: TextStyle(fontSize: 16),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Whisky Connection',
                            style: TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        chapter.whiskyConnection,
                        style: TextStyle(
                          color: Color(0xFFF5F7FA),
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Did You Know
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0x15D4AF37),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Color(0x30D4AF37)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '🧩',
                            style: TextStyle(fontSize: 16),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Did You Know?',
                            style: TextStyle(
                              color: Color(0xFFD4AF37),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        chapter.didYouKnow,
                        style: TextStyle(
                          color: Color(0xFFF5F7FA),
                          fontSize: 14,
                          height: 1.6,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Summary Takeaways
                Text(
                  '📌 Summary Takeaways',
                  style: TextStyle(
                    color: Color(0xFFD4AF37),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ...chapter.summaryTakeaways.map((takeaway) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 6),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: Color(0xFFD4AF37),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              takeaway,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )),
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
          currentSectionIndex > 0
              ? ElevatedButton.icon(
                  onPressed: _goToPreviousSection,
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
          currentSectionIndex < sections.length - 1
              ? ElevatedButton.icon(
                  onPressed: _goToNextSection,
                  icon:
                      Icon(Icons.arrow_forward, color: Colors.black, size: 18),
                  label: Text(
                    'Go to ${sections[currentSectionIndex + 1].name}',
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
    final currentSection = sections[currentSectionIndex];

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
          'Cigars & Pairings',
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
                          'Premium Cigar Experience',
                          style: TextStyle(
                            color: Color(0xFFF5F7FA),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Pairings, Types, Rituals & Academy',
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

                // Section filter chips
                _buildSectionFilterChips(),

                const SizedBox(height: 20),

                // Current section title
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
                        currentSection.emoji,
                        style: TextStyle(fontSize: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentSection.name,
                              style: TextStyle(
                                color: Color(0xFFF5F7FA),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${currentSection.items.length} items • ${currentSection.tag}',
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

                // Items list for current section
                ...currentSection.items.map((item) {
                  if (item is CigarPairing) {
                    return _buildPairingCard(item);
                  } else if (item is CigarType) {
                    return _buildCigarTypeCard(item);
                  } else if (item is CigarRitual) {
                    return _buildRitualCard(item);
                  } else if (item is TobaccoChapter) {
                    return _buildTobaccoChapterCard(item);
                  }
                  return Container();
                }),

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
