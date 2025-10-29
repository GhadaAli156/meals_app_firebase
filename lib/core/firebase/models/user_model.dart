class UserModel{
  String name;
  String email;
  String password;
  List<dynamic> favProducts;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    required this.favProducts});


  //toJson
  Map<String,dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'favProducts': favProducts,
    };
  }

  //fromJson (convert json to object)  (constructor)
    factory UserModel.fromJson(Map<String,dynamic> json){
      return UserModel(
        name: json['name'],
        email: json['email'],
        password: json['password'],
        favProducts: json['favProducts'],
      );
    }
}