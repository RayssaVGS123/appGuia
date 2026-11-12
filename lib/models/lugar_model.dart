
class LugarModel {
  int id;
  String nome;
  double latitude;
  double longitude;
  String descricao;
  String? categoria;
  
  LugarModel({
    required this.id,
    required this.nome,
    this.categoria,
    required this.latitude,
    required this.longitude,
    this.descricao = ''
  });

//Vem da API como json e converte em Map
  factory LugarModel.fromJson(Map<String, dynamic> json) {
    return LugarModel(
      nome: json['nome'], 
      latitude: json['latitude'], 
      longitude: json['longitude'],
      categoria: json['categoria']['nome'] ?? json['categoria'] ['nome'],
      descricao: json['descricao'] ?? "",
      id: json['id']
      );
  }

//converte em json para enviar para a API
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'categoria': categoria,
      'latitude': latitude,
      'longitude': longitude,
      'descricao': descricao
    };
  }
}
