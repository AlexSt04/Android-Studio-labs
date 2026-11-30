import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ====== Culori din design ======
const kPrimary = Color(0xFF0E8CAE);
const kCardTop = Color(0xFF2FADC0);
const kCardBottom = Color(0xFF1C9CB6);
const kDark = Color(0xFF1F2A44);
const kGrey = Color(0xFF8E94A3);
const kLightGrey = Color(0xFFF3F3F5);
const kGreen = Color(0xFF7CC4B0);
const kGreenBg = Color(0xFFD5EDE6);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Doctor App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimary),
      ),
      home: const HomeScreen(),
    );
  }
}


//                      HOMESCREEN
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  TextStyle _font(double size, FontWeight w, Color c) =>
      GoogleFonts.plusJakartaSans(fontSize: size, fontWeight: w, color: c);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 22),
              _searchBar(),
              const SizedBox(height: 22),
              _appointmentCard(context),
              const SizedBox(height: 28),
              _sectionTitle('Health Services'),
              const SizedBox(height: 14),
              _services(),
              const SizedBox(height: 26),
              _sectionTitle('Nearby Doctor'),
              const SizedBox(height: 12),
              _doctorTile('assets/images/dr emmly.jpg', 'Dr. Emmly Lestiryno',
                  'General Practitioner', '3167 Durgan Shores - 500M from you'),
              _doctorTile('assets/images/dr sonja.jpg', 'Dr. Sonja Littel',
                  'Dental Specialist', '950 Sigrid Port - 753M from you'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 17,
          backgroundImage: AssetImage('assets/images/johnatan.jpg'),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hi, Jonathan', style: _font(13, FontWeight.w700, kDark)),
              Text('May you always be healthy',
                  style: _font(9, FontWeight.w400, kGrey)),
            ],
          ),
        ),
        Stack(
          children: [
            const Icon(Icons.notifications_none, size: 26, color: kDark),
            Positioned(
              right: 3,
              top: 2,
              child: Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                    color: Colors.red, shape: BoxShape.circle),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _searchBar() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: kLightGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFF9AA3C0), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text('Search something',
                style: _font(12, FontWeight.w400, kGrey)),
          ),
          const Icon(Icons.tune, color: Color(0xFF9AA3C0), size: 22),
        ],
      ),
    );
  }

  Widget _appointmentCard(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const AppointmentScreen()),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 48),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [kCardTop, kCardBottom],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Appointment',
                          style: _font(10, FontWeight.w500, Colors.white)),
                      const Icon(Icons.chevron_right,
                          color: Colors.white, size: 18),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Icon(Icons.edit_calendar_outlined,
                          color: Colors.white, size: 16),
                      const SizedBox(width: 8),
                      Text('22 October, 2023',
                          style: _font(11, FontWeight.w500, Colors.white)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.access_time,
                          color: Colors.white, size: 16),
                      const SizedBox(width: 8),
                      Text('08:00 AM - 10.30 AM',
                          style: _font(11, FontWeight.w500, Colors.white)),
                    ],
                  ),
                ],
              ),
            ),
            // Buton edit alb
            Positioned(
              right: 16,
              top: 52,
              child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.edit_outlined,
                    color: kCardBottom, size: 17),
              ),
            ),
            // Cardul alb cu doctorul
            Positioned(
              left: 16,
              right: 16,
              bottom: -20,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x22000000),
                        blurRadius: 10,
                        offset: Offset(0, 4)),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.asset(
                        'assets/images/dr richard kandoween.jpg',
                        width: 36,
                        height: 36,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dr. Richar Kandowen',
                              style: _font(11, FontWeight.w700, kDark)),
                          Text('Child Specialist',
                              style: _font(8, FontWeight.w400, kGrey)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chat_bubble_outline,
                        size: 20, color: kDark),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: _font(14, FontWeight.w700, kDark)),
        Text('See All', style: _font(9, FontWeight.w500, kPrimary)),
      ],
    );
  }

  Widget _services() {
    const items = {
      'Tooth': 'assets/images/tooth.png',
      'Eye': 'assets/images/eye.png',
      'Lungs': 'assets/images/lungss.png',
      'Ear': 'assets/images/ear.png',
    };
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items.entries
          .map((e) => Column(
        children: [
          Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: kLightGrey,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(e.value),
          ),
          const SizedBox(height: 6),
          Text(e.key, style: _font(10, FontWeight.w400, kGrey)),
        ],
      ))
          .toList(),
    );
  }

  Widget _doctorTile(String image, String name, String spec, String location) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: const Color(0xFFDADADA),
            backgroundImage: AssetImage(image),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: _font(11, FontWeight.w700, kDark)),
                const SizedBox(height: 2),
                Text(spec, style: _font(9, FontWeight.w400, kGrey)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: kPrimary, size: 14),
                    const SizedBox(width: 4),
                    Text(location, style: _font(9, FontWeight.w400, kGrey)),
                  ],
                ),
              ],
            ),
          ),
          const Icon(Icons.favorite_border, size: 18, color: kGrey),
        ],
      ),
    );
  }
}

//                 APPOINTMENT DETAILS
class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  final List<String> _times = ['10.00 AM', '11.00 AM', '12.00 PM', '01.00 PM'];
  final List<String> _dates = ['Sun 4', 'Mon 5', 'Tue 6', 'Wed 7'];

  int _selectedTime = 1;
  int _selectedDate = 0;

  TextStyle _font(double size, FontWeight w, Color c) =>
      GoogleFonts.openSans(fontSize: size, fontWeight: w, color: c);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    _topBar(),
                    const SizedBox(height: 22),
                    _doctorInfo(),
                    const SizedBox(height: 30),
                    Text('Details',
                        style: _font(16, FontWeight.w700, Colors.black)),
                    const SizedBox(height: 12),
                    Text(
                      'Worem ipsum dolor sit amet, consectetur adipiscing elit. '
                          'Nunc vulputate libero et velit interdum, ac aliquet odio '
                          'mattis. Class aptent taciti sociosqu ad litora torquent '
                          'per conubia nostra, per inceptos himenaeos. Curabitur '
                          'tempus urna at turpis condimentum lobortis. Ut commodo '
                          'efficitur neque. Ut diam quam, semper iaculis '
                          'condimentum ac, vestibulum eu nisl.',
                      style: _font(10, FontWeight.w400, const Color(0xFF555555))
                          .copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 32),
                    _sectionHeader('Working Hours'),
                    const SizedBox(height: 14),
                    _chipRow(_times, _selectedTime, 98,
                            (i) => setState(() => _selectedTime = i)),
                    const SizedBox(height: 28),
                    _sectionHeader('Date'),
                    const SizedBox(height: 14),
                    _chipRow(_dates, _selectedDate, 92,
                            (i) => setState(() => _selectedDate = i)),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
              child: SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Booked: ${_dates[_selectedDate]}, ${_times[_selectedTime]}'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4)),
                  ),
                  child: Text('Book an Appointment',
                      style: _font(16, FontWeight.w700, Colors.white)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar() {
    return SizedBox(
      height: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios_new,
                  size: 20, color: Colors.black),
            ),
          ),
          Text('Appointment', style: _font(22, FontWeight.w700, kPrimary)),
        ],
      ),
    );
  }

  Widget _doctorInfo() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(
            'assets/images/dr_richard.jpg',
            width: 90,
            height: 90,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('Dr.Upul',
                      style: _font(18, FontWeight.w700, Colors.black)),
                  const SizedBox(width: 12),
                  _circleIcon(Icons.chat_bubble_outline),
                  const SizedBox(width: 8),
                  _circleIcon(Icons.phone_outlined),
                  const SizedBox(width: 8),
                  _circleIcon(Icons.videocam_outlined),
                ],
              ),
              const SizedBox(height: 2),
              Text('Denteeth', style: _font(12, FontWeight.w500, kGreen)),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Payment',
                      style: _font(14, FontWeight.w600, Colors.black)),
                  Text('\$120.00',
                      style: _font(15, FontWeight.w700, kGreen)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _circleIcon(IconData icon) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(color: kGreenBg, shape: BoxShape.circle),
      child: Icon(icon, size: 13, color: const Color(0xFF2F6F63)),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: _font(16, FontWeight.w700, Colors.black)),
        Text('See All', style: _font(12, FontWeight.w400, Colors.black)),
      ],
    );
  }

  Widget _chipRow(List<String> items, int selected, double width,
      void Function(int) onTap) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(items.length, (i) {
          final isSel = i == selected;
          return GestureDetector(
            onTap: () => onTap(i),
            child: Container(
              width: width,
              height: 42,
              margin: const EdgeInsets.only(right: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSel ? kPrimary : kLightGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                items[i],
                style: _font(15, FontWeight.w400,
                    isSel ? Colors.white : Colors.black),
              ),
            ),
          );
        }),
      ),
    );
  }
}