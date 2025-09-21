import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../shared/themes/app_colors.dart';

class CardCarousel extends StatefulWidget {
  const CardCarousel({super.key});

  @override
  _CardCarouselState createState() => _CardCarouselState();
}

class _CardCarouselState extends State<CardCarousel> {
  int _currentCardIndex = 0;

  final List<CardItem> cardList = [
    CardItem(
      cardNumber: "5940 3245 9732 5321",
      cardHolder: "Marcell Fujii",
      expiryDate: "12/24",
      cvv: "598",
      shortcuts: [
        ShortcutButton(
          icon: Icons.lock,
          label: 'Bloquear Cartão',
          onTap: () {
            // Implementar ação de bloqueio
          },
        ),
        ShortcutButton(
          icon: Icons.local_gas_station,
          label: 'Pagar com Shell Box',
          onTap: () {
            // Implementar ação de pagamento
          },
        ),
        ShortcutButton(
          icon: Icons.add_card,
          label: 'Pedir Cartão Adicional',
          onTap: () {
            // Implementar ação de pedir cartão adicional
          },
        ),
        ShortcutButton(
          icon: Icons.settings,
          label: 'Configurar Cartão',
          onTap: () {
            // Implementar ação de configuração
          },
        ),
      ],
    ),
    CardItem(
      cardNumber: "1234 5678 9012 3456",
      cardHolder: "John Doe",
      expiryDate: "01/25",
      cvv: "123",
      shortcuts: [
        ShortcutButton(
          icon: Icons.lock,
          label: 'Bloquear Cartão',
          onTap: () {
            // Implementar ação de bloqueio
          },
        ),
        ShortcutButton(
          icon: Icons.upload,
          label: 'Compartilhar',
          onTap: () {
            // Implementar ação de configuração
          },
        ),
        ShortcutButton(
          icon: Icons.settings,
          label: 'Configurar Cartão',
          onTap: () {
            // Implementar ação de configuração
          },
        ),
      ],
    ),
    // Adicione mais CardItem conforme necessário
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrossel de Cartões'),
      ),
      body: Column(
        children: [
          CarouselSlider.builder(
            itemCount: cardList.length,
            itemBuilder:
                (BuildContext context, int itemIndex, int pageViewIndex) {
              return cardList[itemIndex];
            },
            options: CarouselOptions(
              height: 170.0,
              enlargeCenterPage: true,
              autoPlay: false,
              aspectRatio: 18 / 9,
              enableInfiniteScroll: false,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentCardIndex = index;
                });
              },
              viewportFraction: 0.7,
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              children: cardList[_currentCardIndex].shortcuts,
            ),
          ),
        ],
      ),
    );
  }
}

class CardItem extends StatelessWidget {
  final String cardNumber;
  final String cardHolder;
  final String expiryDate;
  final String cvv;
  final List<Widget> shortcuts;

  const CardItem({
    super.key,
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.cvv,
    required this.shortcuts,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: AppColors.grey,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 136,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cardNumber,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text('Nome: $cardHolder'),
              Text('Validade: $expiryDate'),
              Text('CVV: $cvv'),
            ],
          ),
        ),
      ),
    );
  }
}

class ShortcutButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const ShortcutButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Card(
          elevation: 5,
          color: AppColors.grey,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 40),
              const SizedBox(height: 5),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ));
  }
}
