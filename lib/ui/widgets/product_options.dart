import 'package:app_pedidos/core/model/order/extra.dart';
import 'package:flutter/material.dart';

class ProductOptions extends StatefulWidget {
  final List<Extra> extras;
  final List<Extra> initialExtras;
  final String initialObservation;
  final Function(List<Extra> selectedExtras, String observation) onChanged;

  const ProductOptions({
    super.key,
    required this.extras,
    this.initialExtras = const [],
    this.initialObservation = '',
    required this.onChanged,
  });

  @override
  State<ProductOptions> createState() => _ProductOptionsState();
}

class _ProductOptionsState extends State<ProductOptions> {
  final Map<int, int> _extraQuantities = {};
  late final TextEditingController _observationController;

  @override
  void initState() {
    super.initState();
    for (final extra in widget.initialExtras) {
      _extraQuantities[extra.id] = extra.quantity;
    }
    _observationController = TextEditingController(
      text: widget.initialObservation,
    );
    _observationController.addListener(_notifyChanges);
  }

  @override
  void dispose() {
    _observationController.dispose();
    super.dispose();
  }

  void _notifyChanges() {
    final selectedExtras = widget.extras.where((extra) => (_extraQuantities[extra.id] ?? 0) > 0)
        .map((extra) => Extra(id: extra.id, name: extra.name, price: extra.price,
            quantity: _extraQuantities[extra.id]!)).toList();
    widget.onChanged(selectedExtras, _observationController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.extras.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Extras',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Escolha os extras desejados',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...widget.extras.map((extra) {
            final quantity = _extraQuantities[extra.id] ?? 0;
            return ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(extra.name),
              subtitle: Text('+ R\$ ${extra.price.toStringAsFixed(2)} cada unidade'),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(tooltip: 'Remover unidade', onPressed: quantity == 0 ? null : () {
                  setState(() { _extraQuantities[extra.id] = quantity - 1; _notifyChanges(); });
                }, icon: const Icon(Icons.remove_circle_outline)),
                Text('$quantity'),
                IconButton(tooltip: 'Adicionar unidade', onPressed: quantity >= 3 ? null : () {
                  setState(() { _extraQuantities[extra.id] = quantity + 1; _notifyChanges(); });
                }, icon: const Icon(Icons.add_circle_outline)),
              ]),
            );
          }),
          const Divider(),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            const Icon(Icons.chat_bubble_outline, size: 18),
            const SizedBox(width: 6),
            const Text(
              'Alguma observação?',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            Text(
              '${_observationController.text.length}/140',
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _observationController,
          maxLength: 140,
          decoration: InputDecoration(
            hintText: 'Ex: tirar a cebola, maionese à parte etc.',
            counterText: '', // remove contador padrão
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
