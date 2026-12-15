void main(){
  //Exo3.1
  {
    List<String> categories = [
      'electronics',
      'jewelery',
      "men's clothing",
      "women's clothing"
    ];

    print("Exo3.1");
    print(categories.length);
    print("La premiere : ${categories[0]} | La derniere : ${categories[3]}");
    categories.add("alimentation");
    print(categories.contains("jewelery"));
    categories.remove("women's clothing");
    print(categories);

  }
  //Exo3.2
  {
    Map<String ,dynamic> produit = {
      'id' : 1,
      'title': 'Fjallraven Backpack',
      'price': 109.95,
      'category': "men's clothing",
      'rating': 3.9
    };
    print("Titre : ${produit['title']} | Prix : ${produit['price']}");
    produit['price'] = 99.95;
    produit['stock'] = 12;

    print(produit.containsKey('description'));
    for(var entree in produit.entries){
      print("${entree.key} -> ${entree.value}");
    }
  }
  //Exo3.3
  final List<Map<String, dynamic>> catalogue = [
    {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category':
    "men's clothing", 'rating': 3.9},
    {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category':
    "men's clothing", 'rating': 4.1},
    {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category':
    "men's clothing", 'rating': 4.7},
    {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category':
    'jewelery', 'rating': 4.6},
    {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
    {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
  ];
  print("Exo 3.3");
  for (int i = 0; i < catalogue.length; i++) {
    var r = catalogue[i] ;
    print("${i+1}. ${r['title']} : ${r['price'].toStringAsFixed(2)}  €");
  }
  //Exo3.4
  {
    final List<Map<String, dynamic>> catalogue = [
      {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category':
      "men's clothing", 'rating': 3.9},
      {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category':
      "men's clothing", 'rating': 4.1},
      {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category':
      "men's clothing", 'rating': 4.7},
      {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category':
      'jewelery', 'rating': 4.6},
      {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
      {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
    ];

    final nouveautes = [
      {'id': 7, 'title': 'Rain Jacket Women', 'price': 39.99, 'category': "women's clothing", 'rating': 3.8},
      {'id': 8, 'title': 'Silver Ring', 'price': 10.99, 'category': 'jewelery', 'rating': 3.0},
    ];

    final catalogueComplet = [
      ...nouveautes,
      ...catalogue,
    ];

    print(catalogueComplet.length);
  }
}
