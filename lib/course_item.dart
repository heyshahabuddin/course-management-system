
import 'package:flutter/material.dart';

class CourseItem extends StatelessWidget {
  final String title;
  final String image;
  final Map<String, dynamic> batch;
  final Map<String, dynamic> duration;
  final Map<String, dynamic> days;

  CourseItem({
    required this.title,
    required this.image,
    required this.batch,
    required this.duration,
    required this.days,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)
      ),
      elevation: 5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Flexible Image (takes top space proportionally)
          Expanded(
            flex: 4,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(
                  top: Radius.circular(12)
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Badge Row with Icons
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 4
            ),
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                _buildBadge(
                    batch["icon"],
                    batch["text"]
                ),
                _buildBadge(
                    duration["icon"],
                    duration["text"]
                ),
                _buildBadge(
                    days["icon"],
                    days["text"]
                ),
              ],
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),

          //Spacer(),

          // Full-width Button
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(
                      vertical: 10
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "বিস্তারিত দেখুন",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: 6,
          vertical: 2
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
              icon,
              size: 12,
              color: Colors.black54
          ),
          SizedBox(width: 2),
          Text(
            text,
            style: TextStyle(
                fontSize: 10,
                color: Colors.black
            ),
          ),
        ],
      ),
    );
  }
}
