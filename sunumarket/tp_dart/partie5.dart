void main(){

  final List<Map<String, dynamic>> catalogue = [
    {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category':
    "men's clothing", 'rating': 3.9},
    {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category':
    "men's clothing", 'rating': 4.1},
    {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category':
    "men's clothing", 'rating': 4.7},
    {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
    {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
    {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
  ];
  for (var produit in catalogue) {
    print(
        "${produit['title']} : ${badgePrix(produit['price'])}"
    );
  }
  print(fraisLivraison(30));

  //Exo5.3
  for (int i = 0; i < catalogue.length; i++) {
    print("${i + 1}. ${catalogue[i]['title']}");
  }

  int compteur = 0;

  for (var produit in catalogue) {
    if (produit['rating'] >= 4) {
      compteur++;
    }
  }

  print("Produits bien notés : $compteur");

  int stock = 5;

  while (stock >= 2) {
    stock = stock - 2;

    print("Stock restant : $stock");
  }

  print("Rupture de stock");

  print("CODE PROMO");
  print(reductionPromo('BIENVENUE', 12000));
}
//Exo5.1
String badgePrix(double prix) {
  if (prix < 20) {
    return "Petit prix";
  } else if (prix < 100) {
    return "Prix moyen";
  } else {
    return "Premium";
  }
}
//Exo5.2
double fraisLivraison(double totalPanier) =>
    totalPanier >= 50 ? 0.0 : 5.0;

//Exo5.4

double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10;

    case 'TABASKI':
      return sousTotal * 0.20;

    case 'SUNU5':
      return 5.0;

    default:
      print("Code promo invalide");
      return 0.0;
  }
}



