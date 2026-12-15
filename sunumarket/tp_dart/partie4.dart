void main(){
 double res = totalLigne(22.3, 3);
  print(res);
  print(convertirEnFcfa(109.95));
  print(formaterPrix(22));
  print(formaterPrix(14628, devise: 'FCFA', decimales: 0));
  print(appliquerRemise(prix: 64.0).toStringAsFixed(2));  //si on appelle la fonction sans argument Dart va afficher une erreur, car le paramètre prix est obligatoire.
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2));
  print(messageBienvenue("Awa", "Thies"));


 //Exo4.6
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
 var produitsFiltres = catalogue.where((produit) {
   return produit['price'] < 100;
 });
 var Title = catalogue.map((produit) {
   return produit['title'].toUpperCase();
 });
 var total = catalogue.fold(0.0, (total, produit) {
   return total + produit['price'];
 });
 var moyenne = total / catalogue.length;
 print(produitsFiltres.toList());
 print(Title.toList());
 print(total);
 print(moyenne);

 var produitsElectroniques = filtrer(
   catalogue,
       (produit) => produit['category'] == 'electronics',
 );
    print("ELECTONICS");
 for (var produit in produitsElectroniques) {
   print(produit['title']);
 }

 var produitsBienNotes = filtrer(
   catalogue,
       (produit) => produit['rating'] >= 4,
 );
  print("NOTE > = 4 :");
 for (var produit in produitsBienNotes) {
   print(produit['title']);
 }
}
  //Exo4.1
  double totalLigne(double prix, int quantite){ //para positionnel
    return prix * quantite;
  }
  //Exo4.2
  int convertirEnFcfa(double argent) => (argent*655.957).round();

  //Exo4.3
  String formaterPrix(double montant, {String devise = '€', int decimales = 2}){
    return "${montant.toStringAsFixed(decimales)} $devise";
  }

  //Exo4.4

 double appliquerRemise({required double prix, double pourcentage = 10}){
    double reduc = (prix*pourcentage)/100;
    double prixReduc = (prix-reduc);
    return prixReduc;
 }

 //Exo4.5
  String messageBienvenue(String prenom, [String? ville]){
     return (ville == null ? "Bienevenue sur Sunumarket, $prenom!" : "Bienvenue sur SunuMarket, $prenom de $ville");
  }
  //Exo4.6

   List<Map<String, dynamic>> filtrer(
    List<Map<String, dynamic>> produits,
    bool Function(Map<String, dynamic>) critere,
    ) {
      return produits.where(critere).toList();
    }





