import 'package:material_ui/material_ui.dart';

import '../models/dummy_data.dart';

class PropertyCard extends StatelessWidget {
  const PropertyCard({super.key, required this.property});

  final PropertyModel property;

  Widget _info(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 14),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Color(0xFF8A97A8)),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(fontSize: 12, color: Color(0xFF8A97A8)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.asset(
                'assets/images/image.png',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              const Positioned(
                top: 10,
                right: 10,
                child: CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.favorite_border,
                    size: 19,
                    color: Color(0xFF5E83A0),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  property.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2A3A),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _info(Icons.location_on_outlined, property.location),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _info(Icons.bed_outlined, '2 Bed'),
                    _info(Icons.bathtub_outlined, '1 Bath'),
                    _info(Icons.wifi, 'Wi-Fi'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
