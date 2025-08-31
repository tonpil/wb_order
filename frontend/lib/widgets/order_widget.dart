import 'package:flutter/material.dart';
import '../data/model/order.dart';
import '../data/service/order_service.dart';

class OrderWidget extends StatefulWidget {
  const OrderWidget({super.key});

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  Order? _order;
  String? _error;
  bool _isLoading = false;
  final TextEditingController _orderIdController = TextEditingController();

  @override
  void dispose() {
    _orderIdController.dispose();
    super.dispose();
  }

  Future<void> _searchOrder() async {
    final orderId = _orderIdController.text.trim();
    if (orderId.isEmpty) {
      setState(() {
        _error = 'Пожалуйста, введите ID заказа';
      });
      return;
    }

    try {
      setState(() {
        _isLoading = true;
        _error = null;
        _order = null;
      });

      final order = await OrderService.getOrderById(orderId);

      setState(() {
        _order = order;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 50,
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _orderIdController,
                        decoration: const InputDecoration(
                          hintText: 'Введите ID заказа',
                          border: OutlineInputBorder(),
                        ),
                        onSubmitted: (_) => _searchOrder(),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: _isLoading ? null : _searchOrder,
                      child:
                          _isLoading
                              ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                              : const Text('Найти'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              if (_error != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.red.shade100,
                  child: Text(
                    _error!,
                    style: TextStyle(color: Colors.red.shade700),
                  ),
                ),

              if (_order != null) ...[
                const SizedBox(height: 20),
                _buildOrderInfo(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Детали заказа', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Основная информация',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text('ID заказа: ${_order!.orderUid}'),
                Text('Трек номер: ${_order!.trackNumber}'),
                if (_order!.entry != null) Text('Entry: ${_order!.entry}'),
                Text('Дата создания: ${_formatDate(_order!.dateCreated)}'),
                if (_order!.locale != null) Text('Локаль: ${_order!.locale}'),
                if (_order!.customerId != null)
                  Text('ID клиента: ${_order!.customerId}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Информация о доставке',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text('Имя: ${_order!.delivery.name}'),
                Text('Телефон: ${_order!.delivery.phone}'),
                Text('Email: ${_order!.delivery.email}'),
                Text('Адрес: ${_order!.delivery.address}'),
                Text('Город: ${_order!.delivery.city}'),
                Text('Регион: ${_order!.delivery.region}'),
                Text('Индекс: ${_order!.delivery.zip}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Информация о платеже',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text('Транзакция: ${_order!.payment.transaction}'),
                Text('Провайдер: ${_order!.payment.provider}'),
                Text('Валюта: ${_order!.payment.currency}'),
                Text('Сумма: ${_order!.payment.amount}'),
                Text('Банк: ${_order!.payment.bank}'),
                Text('Стоимость доставки: ${_order!.payment.deliveryCost}'),
                Text('Сумма товаров: ${_order!.payment.goodsTotal}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Товары (${_order!.items.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children:
                        _order!.items.asMap().entries.map((entry) {
                          final index = entry.key;
                          final item = entry.value;
                          return Container(
                            width: 200,
                            margin: const EdgeInsets.only(right: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Товар #${index + 1}: ${item.name}'),
                                Text('Бренд: ${item.brand}'),
                                Text('Цена: ${item.price}'),
                                Text('Итоговая цена: ${item.totalPrice}'),
                                Text('Размер: ${item.size}'),
                                Text('Скидка: ${item.sale}%'),
                                Text('Статус: ${item.status}'),
                              ],
                            ),
                          );
                        }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}
