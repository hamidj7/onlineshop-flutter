// ignore_for_file: file_names

import 'product.dart';

class BasketInfo {
    BasketInfo._();

    static final BasketInfo _instance = BasketInfo._();
    static BasketInfo get instance => _instance;

    final List<Product> _items = [];
    List<Product> get items => List.unmodifiable(_items);

    void addItem(Product item) {
        _items.add(item);
    }

    void removeItem(Product item) {
        _items.remove(item);
    }
    void removeItemAtIndex(int index){
      if (index >= 0 && index < _items.length) {
        _items.removeAt(index);
      }
    }

    void clear() {
        _items.clear();
    }

    bool contains(Product product) => _items.contains(product);

}

