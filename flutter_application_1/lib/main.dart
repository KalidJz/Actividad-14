import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/pokemon.dart'; // Asegúrate que la ruta sea correcta

void main() => runApp(const MyApp());

// Widget principal que configura la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PokeApp',
      // Definimos un tema básico para la aplicación
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // La pantalla de inicio será nuestro HomeScreen
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Pantalla de inicio que sí puede manejar estado
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Pokemon? pokemon; // Variable para guardar los datos del Pokémon
  final dio = Dio(); // Instancia de Dio para hacer la petición
  int _currentPokemonId = 1; // Variable para rastrear el ID del Pokémon actual

  @override
  void initState() {
    super.initState();
    getPokemon(_currentPokemonId); // Llama a la función para obtener el primer Pokémon al iniciar
  }

  // Función para obtener datos de un Pokémon por su ID
  Future<void> getPokemon(int id) async {
    // Muestra el indicador de carga mientras se busca un nuevo Pokémon
    setState(() {
      pokemon = null;
    });
    try {
      // Hacemos la petición a la API usando el ID del Pokémon
      final response = await dio.get('https://pokeapi.co/api/v2/pokemon/$id');

      // Actualiza el estado con los nuevos datos, creando un objeto Pokemon
      setState(() {
        pokemon = Pokemon.fromJson(response.data);
      });
    } catch (e) {
      // Manejo de errores por si la petición falla
      print('Error al obtener el Pokémon: $e');
      // Podríamos mostrar un mensaje de error al usuario aquí
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Información de Pokémon'),
        centerTitle: true,
      ),
      body: Center(
        child: pokemon == null
            ? const CircularProgressIndicator() // Muestra un indicador de carga
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Muestra la imagen del Pokémon
                  if (pokemon!.sprites.frontDefault != null)
                    Image.network(
                      pokemon!.sprites.frontDefault!,
                      height: 150,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const CircularProgressIndicator();
                      },
                    ),
                  
                  const SizedBox(height: 20),
                  Text(
                    'Nombre: ${pokemon!.name[0].toUpperCase() + pokemon!.name.substring(1)}',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text('Altura: ${pokemon!.height / 10} m'),
                  Text('Peso: ${pokemon!.weight / 10} kg'),
                  const SizedBox(height: 30),

                  // Fila de botones para navegar entre Pokémon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Botón para ir al Pokémon anterior
                      ElevatedButton(
                        // Se deshabilita si estamos en el primer Pokémon
                        onPressed: _currentPokemonId > 1
                            ? () {
                                setState(() {
                                  _currentPokemonId--;
                                });
                                getPokemon(_currentPokemonId);
                              }
                            : null,
                        child: const Text('Anterior'),
                      ),
                      const SizedBox(width: 20),
                      // Botón para ir al siguiente Pokémon
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _currentPokemonId++;
                          });
                          getPokemon(_currentPokemonId);
                        },
                        child: const Text('Siguiente'),
                      ),
                    ],
                  )
                ],
              ),
      ),
    );
  }
}

