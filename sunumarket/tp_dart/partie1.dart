void main(){
  //Exo1.1
  {
    String titre = "Fjallraven Backpack";
    double prix = 109.95;
    int stock = 12;
    bool enPromo = true;

    print("$titre : $prix € ($stock en stock)");
  }
  //Exo1.2
  {
    var titre = "Fjallraven Backpack";
    var prix = 109.95;
    var stock = 12;
    var enPromo = true;
    //var prix = 'cher'; Dart signale une erreur parce qu'une variable de type double ne peut pas recevoir une valeur de type String.

  }
  //Exo1.3
  {
    const String nomApp = "SunuMarket";//J utilises const parce que ces valeurs sont connues à l'avance et ne sont pas destinées à changer.
    const double tauxFcfa = 655.957;//de meme que pour le tauxFcfa
    final DateTime dateCommande = DateTime.now();//la date est obtenue pendant l'exécution du programme. Une fois affectée à dateCommande, elle ne pourra plus être modifiée.
    //Je ne peux pas utiliser const avec DateTime.now(), car sa valeur n'est pas connue à la compilation.
  }
  //Exo1.4
  {
    const double tauxFcfa = 655.957;
    var prix = 109.95;
    var conv = (prix * tauxFcfa).round();
    print("Prix : $prix € soit $conv FCFA");
  }
  //Exo1.5

  {
    var titre = "Fjallraven Backpack";
    var prix = 109.95;
    var enPromo = true;
    print("==== SunuMarket ====");
    print("$titre");
    print("Prix : $prix €");
    print("En promo : $enPromo");
    print("====================");
  }
}
