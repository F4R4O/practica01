import 'dart:async';

import 'package:practica01/practica01.dart' as practica01;
class Mascota {
  String _nombre;
  int _edad;
  double _peso;

  //Constructor
  Mascota(
      this._nombre,
      this._edad,
      this._peso
      );

  //Getters
  String get nombre => _nombre;
  int get edad => _edad;
  double get peso => _peso;

  //Setters
  set nombre(String n) => _nombre = n;
  set edad(int e) => _edad = e;
  set peso(double p) => _peso = p;

  //Metodo para mostrar la informacion
  void mostrarInfo() {
    print("Nombre: $_nombre | Edad: $_edad | Peso: $_peso");
  }

  String estado(){
    return _peso >= 51 ? "Aprobado" : "Reprobado";
  }

  //Metodo para ver excelencia
  String verificaExcelente() {
    return _peso >= 90 && _peso <= 100 ? "Excelencia" : "";
  }
}

//clase Sistema
class SistemaMascotas {
  List<Mascota> lista = [];

  //Agregar estudiante
  void agregar(Mascota e) {
    lista.add(e);
  }

  //Mostrar todos
  void mostrarTodos() {
    print("\n--- LISTA DE MASCOTAS ---");
    for (var e in lista) {
      e.mostrarInfo();
      print("Estado: ${e.estado()}");
    }
  }

  //Buscar mascota
  void buscar(String nombre) {
    print("\nBuscando mascota...");
    for (var e in lista) {
      if (e.nombre == nombre) {
        e.mostrarInfo();
        return;
      }
    }
    print("No encontrado");
  }
}

void main() {
  SistemaMascotas sistema = SistemaMascotas();

  //Crear objetos
  Mascota e1 = Mascota("Firulays", 5, 51);
  Mascota e2 = Mascota("Garfield", 1, 5.4);
  Mascota e3 = Mascota("Bobby", 3, 21);

  //Agregar al sistema
  sistema.agregar(e1);
  sistema.agregar(e2);
  sistema.agregar(e3);

  //Mostrar todos
  sistema.mostrarTodos();

  //Buscar uno
  sistema.buscar("Firulays");
}

