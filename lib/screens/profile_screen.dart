import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/profile_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nicknameCtrl;
  late TextEditingController _emailCtrl;

  final List<String> pokemonTypes = const [
    'normal', 'fire', 'water', 'electric', 'grass',
    'ice', 'fighting', 'poison', 'ground', 'flying',
  ];

  @override
  void initState() {
    super.initState();

    final profile =
        context.read<ProfileProvider>().profile;

    _nicknameCtrl =
        TextEditingController(text: profile.nickname);
    _emailCtrl =
        TextEditingController(text: profile.email);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (_, provider, __) {
        if (provider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final profile = provider.profile;

        return Scaffold(
          appBar: AppBar(title: const Text('Perfil')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              /// ---------- INFO USUARIO ----------
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Información del usuario',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      TextField(
                        controller: _nicknameCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Nombre',
                        ),
                        onChanged: provider.updateNickname,
                      ),

                      const SizedBox(height: 12),

                      TextField(
                        controller: _emailCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                        ),
                        onChanged: provider.updateEmail,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// Tipos de Pokemons
              const Text(
                'Tipos de Pokémon preferidos',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: pokemonTypes.map((type) {
                  final isSelected =
                      profile.genres.contains(type);

                  return ChoiceChip(
                    label: Text(type.toUpperCase()),
                    selected: isSelected,
                    onSelected: (_) =>
                        provider.toggleGenre(type),
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),

              ElevatedButton(
                onPressed: () async {
                  await provider.saveProfile();
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Perfil guardado'),
                    ),
                  );
                },
                child: const Text('Guardar cambios'),
              ),
            ],
          ),
        );
      },
    );
  }
}
