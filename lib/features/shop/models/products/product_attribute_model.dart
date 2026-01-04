class ProductAttributeModel {

  String? name;
  final List<String>? values;

  ProductAttributeModel({this.name, this.values});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name, 
      'values': values
    };
  }

  factory ProductAttributeModel.fromMap(Map<String, dynamic> data) {

    return ProductAttributeModel(
      name: data['name'] ?? '',
      values: List<String>.from(data['values'])
    );
  }

}