import 'package:flutter/material.dart';

Widget buildPavlovaRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Expanded(
        flex: 2,
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Título
              buildTitle(),
              
              const SizedBox(height: 12),
              
              // 2. Descripción
              buildDescription(),
              
              const SizedBox(height: 12),
              
              // 3. Estrellas
              buildRatingRow(),
              
              const SizedBox(height: 12),
              
              // 4. Info de preparación 
              buildInfoRow(),
            ],
          ),
        ),
      ),
      
      Expanded(
        flex: 3,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          
          child: Image.asset(
            '../../assets/images/tortalinda.jpg',
            fit: BoxFit.cover,
            height: 400,
            
          ),
        ),
      ),
    ],
  );
}

// 1. TÍTULO (CENTRADO)
Widget buildTitle() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 48, 47, 47),
      border: Border.all(color: const Color.fromARGB(255, 61, 61, 61)),
      borderRadius: BorderRadius.circular(4.0),
    ),
    child: const Center(
      child: Text(
        'Strawberry Pavlova',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.white, // ← Cambiado de black54 a white
        ),
      ),
    ),
  );
}

// 2. DESCRIPCIÓN
Widget buildDescription() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 53, 52, 52),
      border: Border.all(color: const Color.fromARGB(255, 43, 42, 42)),
      borderRadius: BorderRadius.circular(4.0),
    ),
    child: const Text(
      'Pavlova is a meringue-based dessert named after the Russian ballerina Anna Pavlova. Pavlova features a crisp crust and soft, light inside, topped with fruit and whipped cream.',
      style: TextStyle(
        fontSize: 14,
        color: Colors.white, // ← Cambiado de black54 a white
        height: 1.5,
      ),
      textAlign: TextAlign.center,
    ),
  );
}

Widget buildRatingRow() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(8.0),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 71, 69, 69),
      border: Border.all(color: const Color.fromARGB(255, 65, 65, 65)),
      borderRadius: BorderRadius.circular(4.0),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Estrellas
        Row(
          children: List.generate(5, (index) {
            return const Icon(
              Icons.star,
              color: Colors.amber, // ← Cambiado de black a amber (estrellas doradas)
              size: 16,
            );
          }),
        ),
        const SizedBox(width: 8),
        // Reviews
        const Text(
          '170 Reviews',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white, // ← Cambiado de black54 a white
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

Widget buildInfoRow() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16.0),
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 71, 69, 69),
      border: Border.all(color: const Color.fromARGB(255, 0, 0, 0)),
      borderRadius: BorderRadius.circular(4.0),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly, // ← Cambiado de center a spaceEvenly
      children: [
        // PREP
        buildInfoColumn(
          icon: Icons.kitchen,
          label: 'PREP:',
          value: '25 min',
        ),
        
        // COOK
        buildInfoColumn(
          icon: Icons.timer,
          label: 'COOK:',
          value: '1 hr',
        ),
        
        // FEEDS
        buildInfoColumn(
          icon: Icons.restaurant,
          label: 'FEEDS:',
          value: '4-6',
        ),
      ],
    ),
  );
}

Widget buildInfoColumn({
  required IconData icon,
  required String label,
  required String value,
}) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Icon(
        icon,
        color: Colors.green,
        size: 24,
      ),
      const SizedBox(height: 4),
      Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white, // ← Cambiado de black54 a white
        ),
      ),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.white70, // ← Cambiado de black54 a white70 (ligero contraste)
        ),
      ),
    ],
  );
}