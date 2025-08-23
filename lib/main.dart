import 'package:flutter/material.dart';
import 'package:poufire/models/modeles.dart';
import 'package:poufire/config/config.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Poufiré',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Accueil(),
    );
  }
}

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFe6e7ee),
      body: SafeArea(
        child: Column(
          children: [
            _buildEntete(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildActionsRapides(),
                    _buildCategories(),
                    _buildSectionMiseEnAvant(),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // floatingActionButton: _buildBoutonActionFlottant(),
      bottomNavigationBar: _buildBarreNavigationBas(),
    );
  }

  Widget _buildEntete() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          _buildConteneurSalutation(jean),
          SizedBox(height: 16),
          _buildBarreDeRecherche(),
        ],
      ),
    );
  }

  Widget _buildConteneurSalutation(Utilisateur user) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Color(0xFFe6e7ee),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFd1d2d9),
            offset: Offset(8, 8),
            blurRadius: 16,
          ),
          BoxShadow(
            color: Color(0xFFfbfcff),
            offset: Offset(-8, -8),
            blurRadius: 16,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bonjour,',
            style: TextStyle(
              color: Color(0xFF2d3748),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 5),
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [Config.colors.couleurbleu, Config.colors.couleurviolet],
            ).createShader(bounds),
            child: Text(
              'Kouadio Jean',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarreDeRecherche() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFFe6e7ee),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFd1d2d9),
            offset: Offset(6, 6),
            blurRadius: 12,
          ),
          BoxShadow(
            color: Color(0xFFfbfcff),
            offset: Offset(-6, -6),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Que recherchez-vous ?',
                hintStyle: TextStyle(color: Color(0xFFa0aec0), fontSize: 14),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
              ),
              style: TextStyle(color: Color(0xFF2d3748), fontSize: 14),
            ),
          ),
          Container(
            margin: EdgeInsets.only(right: 15),
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Config.colors.couleurbleu,
                  Config.colors.couleurviolet,
                ],
              ),
              borderRadius: BorderRadius.circular(17.5),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFd1d2d9),
                  offset: Offset(4, 4),
                  blurRadius: 8,
                ),
                BoxShadow(
                  color: Color(0xFFfbfcff),
                  offset: Offset(-4, -4),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Icon(Icons.search, color: Colors.white, size: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsRapides() {
    final actionsRapides = [
      {'icon': Icons.shopping_bag, 'text': 'Commandes'},
      {'icon': Icons.favorite, 'text': 'Favoris'},
      {'icon': Icons.local_offer, 'text': 'Promos'},
      {'icon': Icons.build, 'text': 'Services'},
    ];

    return Padding(
      padding: EdgeInsets.all(10),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Color(0xFFe6e7ee),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFd1d2d9),
              offset: Offset(8, 8),
              blurRadius: 16,
            ),
            BoxShadow(
              color: Color(0xFFfbfcff),
              offset: Offset(-8, -8),
              blurRadius: 16,
            ),
          ],
        ),
        child: Row(
          children: actionsRapides
              .map((action) => Expanded(child: _buildCarteActionRapide(action)))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildCarteActionRapide(Map<String, dynamic> action) {
    return GestureDetector(
      onTap: () {
        // Logique action rapide
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: Color(0xFFe6e7ee),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFd1d2d9),
              offset: Offset(4, 4),
              blurRadius: 8,
            ),
            BoxShadow(
              color: Color(0xFFfbfcff),
              offset: Offset(-4, -4),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(action['icon'], color: Config.colors.couleurbleu, size: 18),
            SizedBox(height: 6),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  action['text'],
                  style: TextStyle(
                    color: Color(0xFF2d3748),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    final categories = [
      {'icon': Icons.shopping_cart, 'name': 'E-Commerce'},
      {'icon': Icons.palette, 'name': 'Artisanat'},
      {'icon': Icons.local_pharmacy, 'name': 'Pharmacies'},
      {'icon': Icons.content_cut, 'name': 'Beauté'},
    ];

    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Text(
            'Explorez',
            style: TextStyle(
              color: Color(0xFF2d3748),
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(0xFFe6e7ee),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFd1d2d9),
                  offset: Offset(12, 12),
                  blurRadius: 24,
                ),
                BoxShadow(
                  color: Color(0xFFfbfcff),
                  offset: Offset(-12, -12),
                  blurRadius: 24,
                ),
              ],
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return _buildCarteCategorie(categories[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarteCategorie(Map<String, dynamic> categorie) {
    return GestureDetector(
      onTap: () {
        // Navigation catégorie
      },
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Color(0xFFe6e7ee),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFd1d2d9),
              offset: Offset(8, 8),
              blurRadius: 16,
            ),
            BoxShadow(
              color: Color(0xFFfbfcff),
              offset: Offset(-8, -8),
              blurRadius: 16,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Config.colors.couleurbleu,
                    Config.colors.couleurviolet,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFd1d2d9),
                    offset: Offset(4, 4),
                    blurRadius: 8,
                  ),
                  BoxShadow(
                    color: Color(0xFFfbfcff),
                    offset: Offset(-4, -4),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Icon(categorie['icon'], color: Colors.white, size: 22),
            ),
            SizedBox(height: 12),
            // Flexible(
            //   child: Text(
            //     categorie['name'],
            //     style: TextStyle(
            //       color: Color(0xFF2d3748),
            //       fontSize: 13,
            //       fontWeight: FontWeight.w700,
            //     ),
            //     textAlign: TextAlign.center,
            //     maxLines: 1,
            //     overflow: TextOverflow.ellipsis,
            //   ),
            // ),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  categorie['name'],
                  style: TextStyle(
                    color: Color(0xFF2d3748),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionMiseEnAvant() {
    final elementsEnAvant = [
      {
        'icon': Icons.checkroom,
        'name': 'Atelier Aya',
        'type': 'Couture • 0.5km',
        'rating': '4.8 (127)',
      },
      {
        'icon': Icons.chair,
        'name': 'Bois Design',
        'type': 'Menuiserie • 1.2km',
        'rating': '4.9 (89)',
      },
      {
        'icon': Icons.face_retouching_natural,
        'name': 'Beauty Studio',
        'type': 'Cosmétique • 0.8km',
        'rating': '4.7 (203)',
      },
    ];

    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Populaires près de vous',
            style: TextStyle(
              color: Color(0xFF2d3748),
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Color(0xFFe6e7ee),
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFd1d2d9),
                  offset: Offset(12, 12),
                  blurRadius: 24,
                ),
                BoxShadow(
                  color: Color(0xFFfbfcff),
                  offset: Offset(-12, -12),
                  blurRadius: 24,
                ),
              ],
            ),
            child: SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: elementsEnAvant.length,
                itemBuilder: (context, index) {
                  return _buildCarteMiseEnAvant(elementsEnAvant[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCarteMiseEnAvant(Map<String, dynamic> element) {
    return SizedBox(
      width: 260,
      height: 210,
      child: Container(
        margin: EdgeInsets.only(right: 18),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Color(0xFFe6e7ee),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFd1d2d9),
              offset: Offset(8, 8),
              blurRadius: 16,
            ),
            BoxShadow(
              color: Color(0xFFfbfcff),
              offset: Offset(-8, -8),
              blurRadius: 16,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(element['icon'], color: Colors.white, size: 40),
            ),
            SizedBox(height: 8),
            SizedBox(
              height: 22,
              child: Text(
                element['name'],
                style: TextStyle(
                  color: Color(0xFF2d3748),
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(
              height: 20,
              child: Text(
                element['type'],
                style: TextStyle(color: Color(0xFF718096), fontSize: 14),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Spacer(),
            SizedBox(
              height: 24,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('⭐⭐⭐⭐⭐', style: TextStyle(fontSize: 14)),
                  Text(
                    element['rating'],
                    style: TextStyle(
                      color: Color(0xFF4a5568),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBoutonActionFlottant() {
    return Container(
      width: 65,
      height: 65,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0xFFd1d2d9),
            offset: Offset(6, 6),
            blurRadius: 12,
          ),
          BoxShadow(
            color: Color(0xFFfbfcff),
            offset: Offset(-6, -6),
            blurRadius: 12,
          ),
        ],
      ),
      child: FloatingActionButton(
        onPressed: () {
          // Logique ajout nouvel élément
        },
        backgroundColor: Color(0xFFe6e7ee),
        elevation: 0,
        child: Icon(Icons.add, color: Color(0xFF667eea), size: 30),
      ),
    );
  }

  Widget _buildBarreNavigationBas() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Color(0xFFe6e7ee),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFd1d2d9),
            offset: Offset(0, -4),
            blurRadius: 8,
          ),
          BoxShadow(
            color: Color(0xFFfbfcff),
            offset: Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildElementNavigation(Icons.home, 'Accueil', 0),
          _buildElementNavigation(Icons.explore, 'Découvrir', 1),
          _buildElementNavigation(Icons.favorite, 'Favoris', 2),
          _buildElementNavigation(Icons.person, 'Profil', 3),
        ],
      ),
    );
  }

  Widget _buildElementNavigation(IconData icone, String libelle, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _selectedIndex == index
                  ? Color(0xFFe6e7ee)
                  : Colors.transparent,
              shape: BoxShape.circle,
              boxShadow: _selectedIndex == index
                  ? [
                      BoxShadow(
                        color: Color(0xFFd1d2d9),
                        offset: Offset(4, 4),
                        blurRadius: 8,
                      ),
                      BoxShadow(
                        color: Color(0xFFfbfcff),
                        offset: Offset(-4, -4),
                        blurRadius: 8,
                      ),
                    ]
                  : [],
            ),
            child: Icon(
              icone,
              color: _selectedIndex == index
                  ? Color(0xFF667eea)
                  : Color(0xFFa0aec0),
              size: 24,
            ),
          ),
          SizedBox(height: 5),
          Text(
            libelle,
            style: TextStyle(
              color: _selectedIndex == index
                  ? Color(0xFF667eea)
                  : Color(0xFFa0aec0),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
