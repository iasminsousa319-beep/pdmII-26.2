
import 'package:flutter/material.dart';
import '../models/filme.dart';
import '../services/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final ApiService apiService = ApiService();

  List<Filme> filmes = [];

  bool carregando = true;
  String? erro;

  @override
  void initState() {
    super.initState();
    carregarFilmes();
  }

  Future<void> carregarFilmes() async {

    setState(() {
      carregando = true;
      erro = null;
    });

    try {
      final resultado = await apiService.buscarFilmes();

      if (!mounted) return;

      setState(() {
        filmes = resultado;
        carregando = false;
      });

    } catch (e) {

      if (!mounted) return;

      setState(() {
        erro = 'Não foi possível carregar os filmes.';
        carregando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF1F3E8),

      appBar: AppBar(
        title: const Text(
          'Ghibli World',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF557C55),
        foregroundColor: Colors.white,
      ),

      body: carregando
          ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF557C55),
              ),
            )

          : erro != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      const Icon(
                        Icons.error_outline,
                        size: 50,
                        color: Colors.red,
                      ),

                      const SizedBox(height: 10),

                      Text(erro!),

                      const SizedBox(height: 15),

                      ElevatedButton(
                        onPressed: carregarFilmes,
                        child: const Text('Tentar novamente'),
                      ),
                    ],
                  ),
                )

              : RefreshIndicator(
                  onRefresh: carregarFilmes,

                  child: ListView.builder(

                    physics:
                        const AlwaysScrollableScrollPhysics(),

                    padding: const EdgeInsets.all(12),

                    itemCount: filmes.length,

                    itemBuilder: (context, index) {

                      final filme = filmes[index];

                      return Card(

                        margin: const EdgeInsets.only(
                          bottom: 15,
                        ),

                        elevation: 3,

                        color: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            ClipRRect(
                              borderRadius:
                                  const BorderRadius.vertical(
                                top: Radius.circular(15),
                              ),

                              child: Image.network(
                                filme.imagem,

                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,

                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return Container(
                                    height: 200,
                                    width: double.infinity,
                                    color: Colors.grey[300],
                                    child: const Icon(
                                      Icons.movie,
                                      size: 60,
                                    ),
                                  );
                                },
                              ),
                            ),

                            Padding(
                              padding:
                                  const EdgeInsets.all(15),

                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    filme.titulo,

                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                             Text('Direção: ${filme.diretor}'),

Text('Lançamento: ${filme.ano}'),

Text('Avaliação: ${filme.nota}/100'),
                                  const SizedBox(height: 10),

                                  Text(
                                    filme.descricao,

                                    maxLines: 3,
                                    overflow:
                                        TextOverflow.ellipsis,

                                    style: TextStyle(
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}

