import 'package:flutter/material.dart';

/// First Aid Screen
/// Displays basic first aid tips and emergency information
class FirstAidScreen extends StatelessWidget {
  const FirstAidScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // List of first aid tips
    final tips = [
      FirstAidTip(
        title: 'CPR - Cardiopulmonary Resuscitation',
        icon: Icons.favorite,
        steps: [
          'Check responsiveness and call 911',
          'Place person on firm, flat surface',
          'Position hands: place heel of one hand on center of chest',
          'Push hard and fast at least 2 inches deep',
          'Compress chest at least 100 times per minute',
          'Give mouth-to-mouth rescue breaths after every 30 compressions',
        ],
      ),
      FirstAidTip(
        title: 'Choking',
        icon: Icons.lungs,
        steps: [
          'Encourage person to cough forcefully',
          'If unable to cough, perform Heimlich maneuver',
          'Stand behind the person',
          'Place fist above the navel, below ribcage',
          'Grasp fist with other hand and push upward',
          'Repeat until object is dislodged or emergency arrives',
        ],
      ),
      FirstAidTip(
        title: 'Severe Bleeding',
        icon: Icons.bloodtype,
        steps: [
          'Call 911 immediately',
          'Do not remove embedded objects',
          'Apply direct pressure with clean cloth',
          'Maintain pressure for 10-15 minutes',
          'If blood soaks through, add more cloth (don\'t remove first)',
          'Elevate injured area if possible',
          'Apply pressure to artery if bleeding continues',
        ],
      ),
      FirstAidTip(
        title: 'Burns',
        icon: Icons.local_fire_department,
        steps: [
          'Remove from heat source',
          'For minor burns: cool with water for 10-20 minutes',
          'Do NOT apply ice directly',
          'Remove tight jewelry or constrictive items',
          'Cover burn with clean cloth',
          'Do NOT pop blisters',
          'For severe burns: call 911 immediately',
        ],
      ),
      FirstAidTip(
        title: 'Shock',
        icon: Icons.warning,
        steps: [
          'Call 911',
          'Lay person flat on back',
          'Elevate legs 12 inches (unless head/neck injury)',
          'Keep person warm with blanket',
          'Do NOT give food or water',
          'Monitor breathing and consciousness',
          'Be ready to perform CPR',
        ],
      ),
      FirstAidTip(
        title: 'Poisoning',
        icon: Icons.health_and_safety,
        steps: [
          'Call Poison Control: 1-800-222-1222',
          'Have poison container nearby',
          'For ingestion: do NOT induce vomiting',
          'For skin contact: rinse with water for 15-20 minutes',
          'For inhaled poison: move to fresh air',
          'For eye contact: rinse with water for 15 minutes',
          'Monitor vital signs while waiting for help',
        ],
      ),
      FirstAidTip(
        title: 'Fractures & Sprains',
        icon: Icons.model_training,
        steps: [
          'RICE Method: Rest, Ice, Compression, Elevation',
          'Stop activity and rest the injury',
          'Apply ice for 15-20 minutes, 3-4 times daily',
          'Wrap with compression bandage',
          'Elevate above heart level if possible',
          'Take over-the-counter pain medication',
          'Seek medical attention for severe injuries',
        ],
      ),
      FirstAidTip(
        title: 'Head/Neck/Spine Injury',
        icon: Icons.group,
        steps: [
          'Call 911 immediately',
          'Do NOT move the person',
          'Keep neck/spine immobilized',
          'Monitor breathing and consciousness',
          'If unconscious, check for breathing',
          'Be ready to perform CPR (keep head aligned)',
          'Do not remove helmet if wearing one',
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('First Aid Tips'),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: tips.length,
        itemBuilder: (context, index) {
          return FirstAidCard(tip: tips[index]);
        },
      ),
    );
  }
}

/// First Aid Tip Model
class FirstAidTip {
  final String title;
  final IconData icon;
  final List<String> steps;

  FirstAidTip({
    required this.title,
    required this.icon,
    required this.steps,
  });
}

/// First Aid Card Widget
/// Displays expandable card with first aid tips
class FirstAidCard extends StatefulWidget {
  final FirstAidTip tip;

  const FirstAidCard({
    Key? key,
    required this.tip,
  }) : super(key: key);

  @override
  State<FirstAidCard> createState() => _FirstAidCardState();
}

class _FirstAidCardState extends State<FirstAidCard> {
  /// Whether card is expanded
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // Card header (clickable)
          InkWell(
            onTap: () {
              setState(() => _isExpanded = !_isExpanded);
            },
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Icon
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.red[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      widget.tip.icon,
                      color: Colors.red,
                      size: 28,
                    ),
                  ),
                  
                  const SizedBox(width: 16),
                  
                  // Title
                  Expanded(
                    child: Text(
                      widget.tip.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  // Expand icon
                  Icon(
                    _isExpanded
                        ? Icons.expand_less
                        : Icons.expand_more,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
          
          // Card content (steps) - shown when expanded
          if (_isExpanded)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(height: 0),
                  const SizedBox(height: 12),
                  
                  // Steps
                  ...widget.tip.steps.asMap().entries.map((entry) {
                    final index = entry.key + 1;
                    final step = entry.value;
                    
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Step number badge
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '$index',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          
                          const SizedBox(width: 12),
                          
                          // Step text
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                step,
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
