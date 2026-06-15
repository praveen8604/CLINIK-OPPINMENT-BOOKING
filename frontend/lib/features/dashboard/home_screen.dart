import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants.dart';
import '../../providers/auth_provider.dart';
import '../../providers/doctor_provider.dart';
import '../../widgets/doctor_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _searchController = TextEditingController();
  String? activeCategory;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    ref.read(doctorListProvider.notifier).fetchDoctors();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final doctorState = ref.watch(doctorListProvider);

    if (authState.token == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => context.go('/login'));
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(authProvider.notifier).logout();
              context.go('/login');
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          if (index == 1) {
            context.go('/appointments');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month_outlined), label: 'Appointments'),
        ],
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppTheme.primary.withOpacity(0.95),
                  AppTheme.secondary.withOpacity(0.92),
                  const Color(0xFFF4F8FF),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0.16,
              child: Image.network(
                'https://images.unsplash.com/photo-1537368910025-700350fe46c7?auto=format&fit=crop&w=1200&q=80',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 10)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Hello, ${authState.user?.name ?? 'Patient'}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        const Text('Find the right doctor and book your appointment easily.'),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _searchController,
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.search),
                                  hintText: 'Search doctor or specialization',
                                ),
                                onSubmitted: (value) {
                                  if (value.trim().isEmpty) {
                                    ref.read(doctorListProvider.notifier).fetchDoctors(specialization: activeCategory);
                                  } else {
                                    ref.read(doctorListProvider.notifier).searchDoctors(value.trim());
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: () {
                                final value = _searchController.text.trim();
                                if (value.isEmpty) {
                                  ref.read(doctorListProvider.notifier).fetchDoctors(specialization: activeCategory);
                                } else {
                                  ref.read(doctorListProvider.notifier).searchDoctors(value);
                                }
                              },
                              child: const Text('Search'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: doctorCategories.map((category) {
                              final selected = activeCategory == category;
                              return Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(category),
                                  selected: selected,
                                  selectedColor: AppTheme.primary.withOpacity(0.12),
                                  onSelected: (bool value) {
                                    setState(() {
                                      activeCategory = value ? category : null;
                                    });
                                    ref.read(doctorListProvider.notifier).fetchDoctors(specialization: value ? category : null);
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: doctorState.isLoading
                        ? Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary))
                        : doctorState.error != null
                            ? Center(child: Text('Error: ${doctorState.error}'))
                            : doctorState.doctors.isEmpty
                                ? const Center(child: Text('No doctors found. Try a different search or category.'))
                                : ListView.builder(
                                    itemCount: doctorState.doctors.length,
                                    itemBuilder: (context, index) {
                                      return DoctorCard(
                                        doctor: doctorState.doctors[index],
                                        onTap: () => context.go('/doctor/${doctorState.doctors[index].id}'),
                                      );
                                    },
                                  ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
