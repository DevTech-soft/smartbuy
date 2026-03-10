class Product {
  final String id;
  final String name;
  final String codCatSmtN1;
  final String categoryNivel1;
  final String codCatSmtN2;
  final String categoryNivel2;
  final String marca;
  final String formato;
  final String image1;
  final String image2;
  final String image3;
  final String empresa;
  final String nameTottus;
  final int scoreTottus;
  final String marcaTottus;
  final String formatoTottus;
  final int precioTottus;
  final String nameLider;
  final int scoreLider;
  final String marcaLider;
  final String formatoLider;
  final int precioLider;
  final String nameJumbo;
  final int scoreJumbo;
  final String marcaJumbo;
  final String formatoJumbo;
  final int precioJumbo;
  final String created_at;
  final String updated_at;
  int quantity;

  Product({
    required this.codCatSmtN1,
    required this.categoryNivel1,
    required this.codCatSmtN2,
    required this.categoryNivel2,
    required this.nameTottus,
    required this.scoreTottus,
    required this.marcaTottus,
    required this.formatoTottus,
    required this.precioTottus,
    required this.nameLider,
    required this.scoreLider,
    required this.marcaLider,
    required this.formatoLider,
    required this.precioLider,
    required this.nameJumbo,
    required this.scoreJumbo,
    required this.marcaJumbo,
    required this.formatoJumbo,
    required this.precioJumbo,
    required this.id,
    required this.name,
    required this.marca,
    required this.formato,
    required this.image1,
    required this.image2,
    required this.image3,
    required this.empresa,
    required this.created_at,
    required this.updated_at,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'cod_cat_n1_smt': codCatSmtN1,
      'categoria_nivel_1': categoryNivel1,
      'cod_cat_n2_smt': codCatSmtN2,
      'categoria_nivel_2': categoryNivel2,
      'marca': marca,
      'formato': formato,
      'image1': image1,
      'image2': image2,
      'image3': image3,
      'empresa': empresa,
      'name_tottus': nameTottus,
      'score_tottus': scoreTottus,
      'marca_tottus': marcaTottus,
      'formato_tottus': formatoTottus,
      'precio_tottus': precioTottus,
      'name_lider': nameLider,
      'score_lider': scoreLider,
      'marca_lider': marcaLider,
      'formato_lider': formatoLider,
      'precio_lider': precioLider,
      'name_jumbo': nameJumbo,
      'score_jumbo': scoreJumbo,
      'marca_jumbo': marcaJumbo,
      'formato_jumbo': formatoJumbo,
      'precio_jumbo': precioJumbo,
      'created_at': created_at,
      'updated_at': updated_at,
      'quantity': quantity,
    };
  }

  // Agregar un constructor estático para deserializar el mapa en una instancia de Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
        id: json['id'],
        name: json['name'],
        codCatSmtN1: json['cod_cat_n1_smt'],
        categoryNivel1: json['categoria_nivel_1'],
        codCatSmtN2: json['cod_cat_n2_smt'],
        categoryNivel2: json['categoria_nivel_2'],
        marca: json['marca'],
        formato: json['formato'],
        image1: json['image1'],
        image2: json['image2'],
        image3: json['image3'],
        empresa: json['empresa'],
        nameTottus: json['name_tottus'],
        scoreTottus: json['score_tottus'],
        marcaTottus: json['marca_tottus'],
        formatoTottus: json['formato_tottus'],
        precioTottus: json['precio_tottus'],
        nameLider: json['name_lider'],
        scoreLider: json['score_lider'],
        marcaLider: json['marca_lider'],
        formatoLider: json['formato_lider'],
        precioLider: json['precio_lider'],
        nameJumbo: json['name_jumbo'],
        scoreJumbo: json['score_jumbo'],
        marcaJumbo: json['marca_jumbo'],
        formatoJumbo: json['formato_jumbo'],
        precioJumbo: json['precio_jumbo'],
        created_at: json['created_at'],
        updated_at: json['updated_at'],
        quantity: json['quantity'] ?? 1);
  }
}
