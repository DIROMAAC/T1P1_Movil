import 'dart:math';

import 'package:flutter/material.dart';
import 'package:app/constantes.dart' as cons;

class Prin extends StatefulWidget {
  const Prin({super.key});

  @override
  State<Prin> createState() => _PrinState();
}

class _PrinState extends State<Prin> {
  // Estados para la primera fila (cada celda cambia individualmente)
  bool r1c1 = false;
  bool r1c2 = false;
  bool r1c3 = false;
  bool r1c4 = false;

  // Estados para la tercera fila (extremos con extremos, medios con medios)
  bool r3extremos = false;
  bool r3medios = false;

  // Estados para la quinta fila (primera celda fija, las demás cambian)
  bool r51cambio = false;
  bool r52cambio = false;
  bool r53cambio = false;


  // Lista de colores para cada celda (6 filas x 4 columnas)
  List<List<Color>> cellColors = [];

  @override
  void initState() {
    super.initState();
    // Inicializar colores únicos para cada celda
    cellColors = List.generate(6, (row) =>
        List.generate(4, (col) => _generateUniqueColor(row, col))
    );
  }

  Color _generateUniqueColor(int row, int col) {
    // Generar colores diferentes basados en posición
    final hue = ((row * 4 + col) * 30.0) % 360.0;
    return HSVColor.fromAHSV(1.0, hue, 0.7, 0.8).toColor();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Primera fila - cada celda cambia de color individualmente al hacer click
          _buildFirstRow(),

          // Segunda fila - no hace nada
          _buildStaticRow(1),

          // Tercera fila - extremos con extremos, medios con medios
          _buildThirdRow(),

          // Cuarta fila - no hace nada
          _buildStaticRow(3),

          // Quinta fila - primera celda fija, las demás cambian con el color de la primera
          _buildFifthRow(),

          // Sexta fila - no hace nada
          _buildStaticRow(5),
        ],
      ),
    );
  }

  // Primera fila - cada celda cambia individualmente
  Widget _buildFirstRow() {
    return Expanded(
      flex: 2,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r1c1 = !r1c1;
                });
              },
              child: Container(
                color: r1c1 ? randomColor() : cellColors[0][0],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r1c2 = !r1c2;
                });
              },
              child: Container(
                color: r1c2 ? randomColor() : cellColors[0][1],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r1c3 = !r1c3;
                });
              },
              child: Container(
                color: r1c3 ? randomColor() : cellColors[0][2],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r1c4 = !r1c4;
                });
              },
              child: Container(
                color: r1c4 ? randomColor() : cellColors[0][3],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Tercera fila - extremos cambian juntos, medios cambian juntos
  Widget _buildThirdRow() {
    return Expanded(
      flex: 2,
      child: Row(
        children: [
          // Primera celda (extremo)
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r3extremos = !r3extremos;
                });
              },
              child: Container(
                color: r3extremos ? cons.azul1 : cons.azul4,
              ),
            ),
          ),
          // Segunda celda (medio)
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r3medios = !r3medios;
                });
              },
              child: Container(
                color: r3medios ? cons.azul2 : cons.azul3,
              ),
            ),
          ),
          // Tercera celda (medio)
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r3medios = !r3medios;
                });
              },
              child: Container(
                color: r3medios ? cons.azul3 : cons.azul2 ,
              ),
            ),
          ),
          // Cuarta celda (extremo)
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r3extremos = !r3extremos;
                });
              },
              child: Container(
                color: r3extremos ? cons.azul4 : cons.azul1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Quinta fila - primera celda fija, las demás cambian con el color de la primera
  Widget _buildFifthRow() {
    return Expanded(
      flex: 2,
      child: Row(
        children: [
          // Primera celda (fija, no cambia)
          Expanded(
            flex: 3,
            child: Container(
              color: cellColors[4][0],
            ),
          ),
          // Segunda celda (cambia con el color de la primera)
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r51cambio = !r51cambio;
                });
              },
              child: Container(
                color: r51cambio ? cellColors[4][0] : cellColors[4][1],
              ),
            ),
          ),
          // Tercera celda
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r52cambio = !r52cambio;
                });
              },
              child: Container(
                color: r52cambio ? cellColors[4][0] : cellColors[4][2],
              ),
            ),
          ),
          // Cuarta celda
          Expanded(
            flex: 3,
            child: InkWell(
              onTap: () {
                setState(() {
                  r53cambio = !r53cambio;
                });
              },
              child: Container(
                color: r53cambio ? cellColors[4][0] : cellColors[4][3],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Filas estáticas (no hacen nada al hacer click)
  Widget _buildStaticRow(int rowIndex) {
    return Expanded(
      flex: 2,
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              color: cellColors[rowIndex][0],
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              color: cellColors[rowIndex][1],
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              color: cellColors[rowIndex][2],
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              color: cellColors[rowIndex][3],
            ),
          ),
        ],
      ),
    );
  }

  Color randomColor() {
    final Random random = Random();
    return Color(0xFF000000 + random.nextInt(0xFFFFFF));
  }
}