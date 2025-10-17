import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/branch_model.dart';
import '../../reservas/screens/reservation_screen.dart';

class MenuScreen extends StatefulWidget {
  final Branch branch;

  const MenuScreen({super.key, required this.branch});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentFoodImage = 0;
  int _currentDrinkImage = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Menú - ${widget.branch.name}'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Comida'),
            Tab(text: 'Bebidas'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Tab de Comida
          _buildFoodTab(),
          // Tab de Bebidas
          _buildDrinksTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navegar a reserva desde el menú
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ReservationScreen(branch: widget.branch),
            ),
          );
        },
        icon: const Icon(Icons.calendar_today),
        label: const Text('Reservar'),
        backgroundColor: BklynColors.green,
      ),
    );
  }

  Widget _buildFoodTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.branch.foodImages.isNotEmpty) ...[
            _buildImageCarousel(
              images: widget.branch.foodImages,
              currentIndex: _currentFoodImage,
              onPageChanged: (index) {
                setState(() => _currentFoodImage = index);
              },
            ),
            const SizedBox(height: 16),
            _buildImageIndicator(
              count: widget.branch.foodImages.length,
              currentIndex: _currentFoodImage,
            ),
            const SizedBox(height: 24),
          ],
          
          _buildSpecialties(),
          const SizedBox(height: 24),
          _buildMenuActions(),
        ],
      ),
    );
  }

  Widget _buildDrinksTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.branch.drinkImages.isNotEmpty) ...[
            _buildImageCarousel(
              images: widget.branch.drinkImages,
              currentIndex: _currentDrinkImage,
              onPageChanged: (index) {
                setState(() => _currentDrinkImage = index);
              },
            ),
            const SizedBox(height: 16),
            _buildImageIndicator(
              count: widget.branch.drinkImages.length,
              currentIndex: _currentDrinkImage,
            ),
            const SizedBox(height: 24),
          ],
          
          _buildMenuActions(),
        ],
      ),
    );
  }

  Widget _buildImageCarousel({
    required List<String> images,
    required int currentIndex,
    required Function(int) onPageChanged,
  }) {
    return CarouselSlider.builder(
      itemCount: images.length,
      options: CarouselOptions(
        height: 250,
        viewportFraction: 0.9,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 5),
        onPageChanged: (index, reason) => onPageChanged(index),
      ),
      itemBuilder: (context, index, realIndex) {
        return GestureDetector(
          onTap: () {
            // TODO: Implementar zoom de imagen
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: images[index],
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: BklynColors.grey,
                ),
                errorWidget: (context, url, error) => Container(
                  color: BklynColors.grey,
                  child: Icon(Icons.error, color: BklynColors.white),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildImageIndicator({required int count, required int currentIndex}) {
    return Center(
      child: AnimatedSmoothIndicator(
        activeIndex: currentIndex,
        count: count,
        effect: ExpandingDotsEffect(
          dotHeight: 8,
          dotWidth: 8,
          activeDotColor: BklynColors.beige,
          dotColor: BklynColors.grey,
        ),
      ),
    );
  }

  Widget _buildSpecialties() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Especialidades',
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: widget.branch.specialties.map((specialty) {
            return Chip(
              label: Text(specialty),
              backgroundColor: BklynColors.beige.withOpacity(0.2),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildMenuActions() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              // TODO: Implementar visualización de PDF
              _showPdfViewer();
            },
            icon: const Icon(Icons.menu_book),
            label: const Text('Ver Menú Completo (PDF)'),
            style: ElevatedButton.styleFrom(
              backgroundColor: BklynColors.red,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              // TODO: Implementar compartir menú
              _shareMenu();
            },
            icon: const Icon(Icons.share),
            label: const Text('Compartir Menú'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: BorderSide(color: BklynColors.beige),
            ),
          ),
        ),
      ],
    );
  }

  void _showPdfViewer() {
    // TODO: Implementar con flutter_pdfview
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Menú PDF'),
        content: Text('Aquí se mostrará el PDF del menú'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _shareMenu() {
    // TODO: Implementar con share_plus
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Compartir menú implementado')),
    );
  }
}