class AuthModel {
  final bool status;
  final String msg;
  final Map? data;

  AuthModel({required this.status, required this.msg, required this.data});

  factory AuthModel.fromJSon(Map<String, dynamic> json) {
    return AuthModel(
      status: json["status"],
      msg: json["message"],
      data: json["data"],
    );
  }
}
