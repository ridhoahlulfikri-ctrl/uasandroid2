import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/doa_data.dart';
import '../models/doa_model.dart';
import '../widgets/doa_card.dart';
import 'detail_doa_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseHelper db = DatabaseHelper.instance;

  List<Doa> doaList = [];
  List<Doa> filteredList = [];

  final TextEditingController searchController = TextEditingController();

  bool isLoading = true;
  bool showFavoriteOnly = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  List<Doa> _applyFilters(List<Doa> source) {
    final query = searchController.text.trim().toLowerCase();

    final filteredByFavorite = showFavoriteOnly
        ? source.where((doa) => doa.favorite == 1).toList()
        : source;

    if (query.isEmpty) {
      return filteredByFavorite;
    }

    return filteredByFavorite.where((doa) {
      final judul = doa.judul.toLowerCase();
      final latin = doa.latin.toLowerCase();
      final arti = doa.arti.toLowerCase();

      return judul.contains(query) ||
          latin.contains(query) ||
          arti.contains(query);
    }).toList();
  }

  Future<void> loadData() async {
    try {
      final dbData = await db.getAllDoa();
      final baseList = <Doa>[...defaultDoaList, ...dbData];

      setState(() {
        doaList = baseList;
        filteredList = _applyFilters(baseList);
        isLoading = false;
      });
    } catch (e) {
      print("ERROR DATABASE: $e");

      setState(() {
        doaList = defaultDoaList;
        filteredList = _applyFilters(defaultDoaList);
        isLoading = false;
      });
    }
  }

  Future<void> searchDoa(String keyword) async {
    setState(() {
      filteredList = _applyFilters(doaList);
    });
  }

  Future<void> refreshData() async {
    await loadData();
  }

  Future<void> toggleFavorite(Doa doa) async {
    await db.toggleFavorite(doa);
    doa.favorite = doa.favorite == 1 ? 0 : 1;

    setState(() {
      filteredList = _applyFilters(doaList);
    });
  }

  Widget _buildFilterButton({
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onPressed,
  }) {
    return Expanded(
      child: Material(
        color: selected ? Colors.green : Colors.white,
        borderRadius: BorderRadius.circular(16),
        elevation: selected ? 3 : 1,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selected ? Colors.green : Colors.grey.shade300,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: selected ? Colors.white : Colors.green.shade700,
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: selected ? Colors.white : Colors.green.shade700,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF2),
      appBar: AppBar(
        title: const Text("Doa Harian"),
        centerTitle: true,
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refreshData,
          color: Colors.green.shade700,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: [Colors.green.shade700, Colors.green.shade400],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            "Temukan doa yang ingin dibaca",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.auto_awesome, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: searchController,
                      onChanged: searchDoa,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Cari doa...",
                        hintStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.2),
                        prefixIcon: const Icon(Icons.search, color: Colors.white),
                        suffixIcon: searchController.text.isEmpty
                            ? null
                            : IconButton(
                                onPressed: () {
                                  searchController.clear();
                                  searchDoa('');
                                },
                                icon: const Icon(Icons.clear, color: Colors.white),
                              ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildFilterButton(
                    label: "Semua",
                    icon: Icons.menu_book,
                    selected: !showFavoriteOnly,
                    onPressed: () {
                      setState(() {
                        showFavoriteOnly = false;
                      });
                      loadData();
                    },
                  ),
                  const SizedBox(width: 10),
                  _buildFilterButton(
                    label: "Favorit",
                    icon: Icons.favorite,
                    selected: showFavoriteOnly,
                    onPressed: () {
                      setState(() {
                        showFavoriteOnly = true;
                      });
                      loadData();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Text(
                    "${filteredList.length} doa",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      showFavoriteOnly ? "Mode favorit" : "Mode semua",
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (filteredList.isEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.menu_book_outlined, size: 80, color: Colors.grey),
                      SizedBox(height: 12),
                      Text(
                        "Belum ada doa yang cocok",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  children: filteredList.map((doa) {
                    return DoaCard(
                      doa: doa,
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailDoaScreen(
                              doa: doa,
                              onFavoriteChanged: loadData,
                            ),
                          ),
                        );

                        if (result == true) {
                          loadData();
                        }
                      },
                      onFavoriteTap: () async {
                        await toggleFavorite(doa);
                      },
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}