import 'package:flutter/material.dart';

import '../../../shared/app_colors.dart';

class MarketplacePage extends StatelessWidget {
  const MarketplacePage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = const [
      _MarketProduct(
        title: 'Abono orgánico certificado',
        seller: 'Selva Negra',
        price: 'C\$ 420 / quintal',
        detail: 'Pulpa compostada con certificación de impacto cero.',
        icon: Icons.compost_outlined,
      ),
      _MarketProduct(
        title: 'Café pergamino trazable',
        seller: 'Cooperativa San Ramón',
        price: 'C\$ 3,100 / qq',
        detail:
            'Trayecto registrado desde beneficio hasta almacén comunitario.',
        icon: Icons.coffee_outlined,
      ),
      _MarketProduct(
        title: 'Lote de cosecha 2026',
        seller: 'Hacienda Monteverde',
        price: 'Negociable',
        detail:
            'Cosecha con datos de origen, humedad, proceso y ruta publicada.',
        icon: Icons.agriculture_outlined,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.linen,
      appBar: AppBar(
        title: const Text('Marketplace biocéntrico'),
        backgroundColor: AppColors.cream,
        actions: [
          TextButton.icon(
            onPressed: () => Navigator.of(context).pushNamed('/publicar'),
            icon: const Icon(Icons.add_circle_outline),
            label: const Text('Publicar'),
          ),
          TextButton.icon(
            onPressed: () => Navigator.of(context).pushReplacementNamed('/'),
            icon: const Icon(Icons.home_outlined),
            label: const Text('Inicio'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Productos, cosechas y excedentes publicados por la comunidad',
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Cualquier usuario o compañía puede publicar productos, cosechas, abono orgánico y trayectos con información verificable.',
                  style: TextStyle(color: AppColors.muted, fontSize: 16),
                ),
                const SizedBox(height: 22),
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    labelText: 'Buscar por producto, finca, usuario o empresa',
                    filled: true,
                    fillColor: AppColors.cream,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (final product in products)
                      SizedBox(
                        width: 340,
                        child: _ProductCard(product: product),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MarketProduct {
  const _MarketProduct({
    required this.title,
    required this.seller,
    required this.price,
    required this.detail,
    required this.icon,
  });

  final String title;
  final String seller;
  final String price;
  final String detail;
  final IconData icon;
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final _MarketProduct product;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(product.icon, color: AppColors.forest, size: 32),
          const SizedBox(height: 14),
          Text(
            product.title,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(product.seller, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 14),
          Text(
            product.price,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(product.detail, style: const TextStyle(height: 1.35)),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.visibility_outlined),
            label: const Text('Ver trayectoria'),
          ),
        ],
      ),
    );
  }
}
