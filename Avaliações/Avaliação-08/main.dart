import 'package:flutter/material.dart';

void main() {
  runApp(const MeuApp());
}

// ==========================================
// 1. MODELOS DE DADOS
// ==========================================
class Produto {
  final String id;
  final String nome;
  final double preco;

  const Produto({
    required this.id,
    required this.nome,
    required this.preco,
  });
}

class ItemCarrinho {
  final Produto produto;
  int quantidade;

  ItemCarrinho({
    required this.produto,
    this.quantidade = 1,
  });

  double get subtotal => produto.preco * quantidade;
}

// ==========================================
// 2. GERENCIAMENTO DE ESTADO (CONTROLLER)
// ==========================================
class CarrinhoController extends ChangeNotifier {
  final List<ItemCarrinho> _itens = [];

  List<ItemCarrinho> get itens => List.unmodifiable(_itens);

  int get totalItens => _itens.fold(0, (soma, item) => soma + item.quantidade);

  double get valorTotal => _itens.fold(0.0, (soma, item) => soma + item.subtotal);

  void adicionar(Produto produto) {
    final index = _itens.indexWhere((item) => item.produto.id == produto.id);
    if (index >= 0) {
      _itens[index].quantidade++;
    } else {
      _itens.add(ItemCarrinho(produto: produto));
    }
    notifyListeners();
  }

  void remover(String produtoId) {
    final index = _itens.indexWhere((item) => item.produto.id == produtoId);
    if (index >= 0) {
      if (_itens[index].quantidade > 1) {
        _itens[index].quantidade--;
      } else {
        _itens.removeAt(index);
      }
      notifyListeners();
    }
  }

  void limpar() {
    _itens.clear();
    notifyListeners();
  }
}

// ==========================================
// 3. INTERFACE (TELAS DO APLICATIVO)
// ==========================================
class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    final carrinho = CarrinhoController();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: TelaCatalogo(carrinho: carrinho),
    );
  }
}

class TelaCatalogo extends StatelessWidget {
  final CarrinhoController carrinho;

  const TelaCatalogo({super.key, required this.carrinho});

  static const List<Produto> _catalogo = [
    Produto(id: '1', nome: 'Teclado Mecânico', preco: 350.00),
    Produto(id: '2', nome: 'Mouse Sem Fio', preco: 180.00),
    Produto(id: '3', nome: 'Monitor 27" 4K', preco: 1890.00),
    Produto(id: '4', nome: 'Headset Gamer', preco: 290.00),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loja Flutter'),
        actions: [
          ListenableBuilder(
            listenable: carrinho,
            builder: (context, _) {
              return IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TelaCarrinho(carrinho: carrinho),
                    ),
                  );
                },
                icon: Badge(
                  label: Text('${carrinho.totalItens}'),
                  isLabelVisible: carrinho.totalItens > 0,
                  child: const Icon(Icons.shopping_cart),
                ),
              );
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: ListView.builder(
        itemCount: _catalogo.length,
        itemBuilder: (context, index) {
          final produto = _catalogo[index];
          return ListTile(
            title: Text(produto.nome),
            subtitle: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),
            trailing: FilledButton.icon(
              onPressed: () {
                carrinho.adicionar(produto);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${produto.nome} adicionado!'),
                    duration: const Duration(milliseconds: 800),
                  ),
                );
              },
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Adicionar'),
            ),
          );
        },
      ),
    );
  }
}

class TelaCarrinho extends StatelessWidget {
  final CarrinhoController carrinho;

  const TelaCarrinho({super.key, required this.carrinho});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seu Carrinho')),
      body: ListenableBuilder(
        listenable: carrinho,
        builder: (context, _) {
          if (carrinho.itens.isEmpty) {
            return const Center(child: Text('O carrinho está vazio.'));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: carrinho.itens.length,
                  itemBuilder: (context, index) {
                    final item = carrinho.itens[index];
                    return ListTile(
                      title: Text(item.produto.nome),
                      subtitle: Text(
                        '${item.quantidade}x R\$ ${item.produto.preco.toStringAsFixed(2)}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () => carrinho.remover(item.produto.id),
                          ),
                          Text('${item.quantidade}'),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () => carrinho.adicionar(item.produto),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total: R\$ ${carrinho.valorTotal.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    FilledButton(
                      onPressed: carrinho.itens.isEmpty
                          ? null
                          : () {
                              carrinho.limpar();
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Compra realizada com sucesso!'),
                                ),
                              );
                            },
                      child: const Text('Finalizar Compra'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
