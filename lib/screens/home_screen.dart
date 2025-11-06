import 'package:flutter/material.dart';
import '../widgets/deal_section.dart';
import '../widgets/section_title.dart';
import '../widgets/freelancer_list.dart';
import '../widgets/service_list.dart';
import '../widgets/best_booking.dart';
import '../widgets/best_booking2.dart';
import '../widgets/recommended_workshops.dart';
import '../widgets/search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {},
        ),
        title: const Text("E-Commerce"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.black),
            onPressed: () {},
          ),
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 222, 213, 213),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color.fromARGB(255, 5, 3, 3),
                width: 1,
              ),
            ),
            child: IconButton(
              icon: const Icon(Icons.shopping_cart, color: Colors.black),
              onPressed: () => Navigator.pushNamed(context, '/Satu'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SearchBarWidget(),
            const DealSection(),
            SizedBox(height: 20),
            // ✅ Setiap SectionTitle sekarang wajib punya onViewAll
            SectionTitle(
              title: "Top Rated Freelancers",
              onViewAll: () {
                Navigator.pushNamed(context, '/freelancers');
              },
            ),
            SizedBox(height: 20),
            FreelancerList(),
            SizedBox(height: 20),
            SectionTitle(
              title: "Top Services",
              onViewAll: () {
                Navigator.pushNamed(context, '/services');
              },
            ),
            const ServiceList(),
            SizedBox(height: 20),
            SectionTitle(
              title: "Best Booking",
              onViewAll: () {
                Navigator.pushNamed(context, '/best-booking');
              },
            ),
            SizedBox(height: 20),
            const BestBooking(),
            const BestBooking2(),
            SizedBox(height: 20),
            SectionTitle(
              title: "Recommended Workshops",
              onViewAll: () {
                Navigator.pushNamed(context, '/workshops');
              },
            ),
            const RecommendedWorkshopsPage(),
          ],
        ),
      ),
    );
  }
}
