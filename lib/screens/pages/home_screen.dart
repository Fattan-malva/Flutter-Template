import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/search_bar.dart' as custom;
import '../../widgets/category_card.dart';
import '../../widgets/class_card.dart';
import '../../widgets/trainer_card.dart';
import '../../providers/classes_provider.dart';
import '../../services/dummy_data.dart';
import '../../models/gym_class.dart';
import '../class_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final classesProv = Provider.of<ClassesProvider>(context);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            custom.SearchBar(
                controller: _searchCtl,
                onChanged: (q) {
                  // optional: setState to show search results
                }),
            SizedBox(height: 16),
            Text('Kategori', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                CategoryCard(
                    label: 'Yoga', icon: Icons.self_improvement, onTap: () {}),
                CategoryCard(
                    label: 'Kardio', icon: Icons.favorite, onTap: () {}),
                CategoryCard(
                    label: 'Strength',
                    icon: Icons.fitness_center,
                    onTap: () {}),
                CategoryCard(
                    label: 'Dance', icon: Icons.music_note, onTap: () {}),
              ]),
            ),
            SizedBox(height: 18),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Kelas Untuk Anda',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              Text('Lihat semua', style: TextStyle(color: Colors.blue))
            ]),
            SizedBox(height: 12),
            Container(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: classesProv.classes.length,
                itemBuilder: (_, i) => ClassCard(
                  gymClass: classesProv.classes[i],
                  onTap: () => Navigator.pushNamed(
                      context, ClassDetailScreen.routeName,
                      arguments: classesProv.classes[i]),
                ),
              ),
            ),
            SizedBox(height: 18),
            Text('Pelatih Populer',
                style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            Container(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: demoTrainers.length,
                itemBuilder: (_, i) {
                  final t = demoTrainers[i];
                  return Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: TrainerCard(
                        name: t.name,
                        avatar: t.avatar,
                        onTap: () => Navigator.pushNamed(context, '/trainer',
                            arguments: t)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
