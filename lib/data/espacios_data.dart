// lib/data/espacios_data.dart
import 'package:pukarasports/models/espacio.dart';
import 'package:pukarasports/models/cancha.dart';

/// Canchas del Complejo A (4 canchas)
final List<Cancha> canchasComplejoA = [
  Cancha(
    nombre: "Cancha Sintética A1",
    capacidadJugadores: 10,
    precioPorHora: 70.0,
    disciplinas: ["Fútbol 7"],
    imagenPath: "assets/imagenes/cancha1.jpg",
  ),
  Cancha(
    nombre: "Cancha Sintética A2",
    capacidadJugadores: 6,
    precioPorHora: 55.0,
    disciplinas: ["Fútbol 5"],
    imagenPath: "assets/imagenes/cancha2.jpg",
  ),
  Cancha(
    nombre: "Cancha Techada A3",
    capacidadJugadores: 8,
    precioPorHora: 50.0,
    disciplinas: ["Fútbol Sala"],
    imagenPath: "assets/imagenes/cancha3.jpg",
  ),
  Cancha(
    nombre: "Cancha Multiuso A4",
    capacidadJugadores: 12,
    precioPorHora: 40.0,
    disciplinas: ["Voleibol", "Básquet"],
    imagenPath: "assets/imagenes/cancha4.jpg",
  ),
];

/// Canchas del Complejo B (5 canchas)
final List<Cancha> canchasComplejoB = [
  Cancha(
    nombre: "Cancha Sintética B1",
    capacidadJugadores: 11,
    precioPorHora: 80.0,
    disciplinas: ["Fútbol 8"],
    imagenPath: "assets/imagenes/cancha5.jpg",
  ),
  Cancha(
    nombre: "Cancha Sintética B2",
    capacidadJugadores: 10,
    precioPorHora: 65.0,
    disciplinas: ["Fútbol 7"],
    imagenPath: "assets/imagenes/cancha6.jpg",
  ),
  Cancha(
    nombre: "Cancha Multiuso B3",
    capacidadJugadores: 10,
    precioPorHora: 45.0,
    disciplinas: ["Básquet"],
    imagenPath: "assets/imagenes/cancha7.jpg",
  ),
  Cancha(
    nombre: "Cancha Multiuso B4",
    capacidadJugadores: 10,
    precioPorHora: 40.0,
    disciplinas: ["Voleibol"],
    imagenPath: "assets/imagenes/cancha8.jpg",
  ),
  Cancha(
    nombre: "Cancha Urbana B5",
    capacidadJugadores: 6,
    precioPorHora: 35.0,
    disciplinas: ["Street Football"],
    imagenPath: "assets/imagenes/cancha9.jpg",
  ),
];

/// Canchas del Complejo C (4 canchas)
final List<Cancha> canchasComplejoC = [
  Cancha(
    nombre: "Cancha Sintética C1",
    capacidadJugadores: 22,
    precioPorHora: 120.0,
    disciplinas: ["Fútbol 11"],
    imagenPath: "assets/imagenes/cancha10.jpg",
  ),
  Cancha(
    nombre: "Cancha Sintética C2",
    capacidadJugadores: 10,
    precioPorHora: 85.0,
    disciplinas: ["Fútbol 8"],
    imagenPath: "assets/imagenes/cancha11.jpg",
  ),
  Cancha(
    nombre: "Cancha Techada C3",
    capacidadJugadores: 10,
    precioPorHora: 60.0,
    disciplinas: ["Básquet Profesional"],
    imagenPath: "assets/imagenes/cancha12.jpg",
  ),
  Cancha(
    nombre: "Cancha Multiuso C4",
    capacidadJugadores: 12,
    precioPorHora: 55.0,
    disciplinas: ["Voleibol Profesional"],
    imagenPath: "assets/imagenes/cancha13.jpg",
  ),
];

/// Lista de Espacios Deportivos (cada uno incluye su lista de canchas)
final List<EspacioDeportivo> espaciosDeportivos = [
  EspacioDeportivo(
    nombre: "Complejo Deportivo A",
    descripcion: "Espacio con canchas sintéticas y multiusos para diferentes deportes.",
    direccion: "Av. Los Pinos #123",
    horaApertura: "06:00",
    horaCierre: "22:00",
    imagenPath: "assets/imagenes/espacio1.jpg",
    canchas: canchasComplejoA,
  ),
  EspacioDeportivo(
    nombre: "Centro Deportivo B",
    descripcion: "Canchas amplias, techadas y al aire libre para todo público.",
    direccion: "Calle Sucre #456",
    horaApertura: "07:00",
    horaCierre: "23:00",
    imagenPath: "assets/imagenes/espacio2.jpg",
    canchas: canchasComplejoB,
  ),
  EspacioDeportivo(
    nombre: "MegaCentro Deportivo C",
    descripcion: "El complejo deportivo más grande, ideal para torneos locales.",
    direccion: "Av. América #789",
    horaApertura: "05:30",
    horaCierre: "23:30",
    imagenPath: "assets/imagenes/espacio3.jpg",
    canchas: canchasComplejoC,
  ),
];
