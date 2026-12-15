void main(){
  //Exo2.1
  {
    String? description = "Sac a dos";

    var long = description?.length;
    print("$long");
    print(description ?? "Pas de description");
  }
  //Exo2.2
  {
    double? note = 4.5;
    print(note == 4.5 ? "Note : 4.5/5"
               : "Pas de note");
  }
  //Exo2.3
  {
    String? description;
    print(description!.length); //// Dart signale une erreur à l'exécution parce que l'opérateur !
// indique que la variable n'est pas null, alors qu'elle contient réellement null.
  }
}
