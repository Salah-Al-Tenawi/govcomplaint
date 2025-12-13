class Filuar {
  final String message;
  final String? retyafter;
  final String ?erorr  ;
  const Filuar({required this.message ,this.retyafter, this.erorr });

  factory Filuar.fromJson(Map<String, dynamic> json) {
    return Filuar(
      message: json['message'] ?? json['error']['message'] ?? json['error'],
      retyafter:  json['retry_after'],
      erorr: json["error"]

    );
  }
}
