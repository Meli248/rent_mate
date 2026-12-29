import 'package:material_ui/material_ui.dart';
import 'package:rent_mate/models/dummy_data.dart';
import 'package:rent_mate/models/roommate_mode.dart';
import 'package:rent_mate/widgets/property_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _header() {
    return Row(
      children: [
        Image.asset('assets/images/logo.png', width: 44, height: 44),
        const SizedBox(width: 10),
        const Text(
          'RentMate',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2A3A),
          ),
        ),
        const Spacer(),
        const CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.notifications_none, color: Color(0xFF1E2A3A)),
        ),
        const SizedBox(width: 10),
        const CircleAvatar(
          backgroundColor: Color(0xFF5E83A0),
          child: Text(
            'MS',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _search() {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide.none,
    );
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search rooms, flats or areas in Kathmandu...',
        hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF8A97A8)),
        prefixIcon: const Icon(Icons.search, color: Color(0xFF8A97A8)),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        enabledBorder: border,
        focusedBorder: border,
      ),
    );
  }

  Widget _profileBanner() {
    return const Card(
      color: Color(0xFF5E83A0),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Meli Shakya',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.location_on_outlined, size: 15, color: Colors.white),
                SizedBox(width: 4),
                Text(
                  'Kathmandu Valley',
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _action(IconData icon, String label) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Column(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFEAF3FB),
                child: Icon(icon, color: const Color(0xFF5E83A0)),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(fontSize: 11, color: Color(0xFF1E2A3A)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _matchBanner() {
    return const Card(
      color: Color(0xFF5E83A0),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.white24,
          child: Icon(Icons.auto_awesome, color: Colors.white),
        ),
        title: Text(
          'Find your perfect match',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        subtitle: Text(
          'AI analyses budget, lifestyle & location',
          style: TextStyle(fontSize: 11, color: Colors.white),
        ),
      ),
    );
  }

  Widget _heading(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E2A3A),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'See all',
              style: TextStyle(fontSize: 12, color: Color(0xFF3F4A5A)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _roommate(RoommateModel roommate) {
    final initials = roommate.name.split(' ').map((word) => word[0]).join();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          leading: CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFF5E83A0),
            child: Text(
              initials,
              style: const TextStyle(fontSize: 13, color: Colors.white),
            ),
          ),
          title: Text(
            roommate.name,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E2A3A),
            ),
          ),
          subtitle: Text(
            roommate.location,
            style: const TextStyle(fontSize: 11, color: Color(0xFF8A97A8)),
          ),
          trailing: const Icon(Icons.chevron_right, color: Color(0xFF8A97A8)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _header(),
            const SizedBox(height: 20),
            _search(),
            const SizedBox(height: 14),
            _profileBanner(),
            const SizedBox(height: 14),
            Row(
              spacing: 8,
              children: [
                _action(Icons.apartment_outlined, 'Rooms'),
                _action(Icons.person_outline, 'Roommates'),
                _action(Icons.auto_awesome_outlined, 'AI match'),
                _action(Icons.account_balance_wallet_outlined, 'Bills'),
              ],
            ),
            const SizedBox(height: 14),
            _matchBanner(),
            _heading('Top picks for you'),
            SizedBox(
              height: 276,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(bottom: 8),
                itemCount: lstProperties.length,
                separatorBuilder: (context, index) => const SizedBox(width: 20),
                itemBuilder: (context, index) => SizedBox(
                  width: 288,
                  child: PropertyCard(property: lstProperties[index]),
                ),
              ),
            ),
            _heading('Roommates near you'),
            for (final roommate in lstRoommates) _roommate(roommate),
          ],
        ),
      ),
    );
  }
}
