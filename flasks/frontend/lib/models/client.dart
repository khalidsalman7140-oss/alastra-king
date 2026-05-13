class Client {
  final String email;
  final String? phone;
  final String? fullName;
  final String? profileUrl;
  final String? token;

  Client({required this.email, this.phone, this.fullName, this.profileUrl, this.token});

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      email: json['email'] as String,
      phone: json['phone'] as String?,
      fullName: json['full_name'] as String?,
      profileUrl: json['profile_image'] as String?,
      token: json['auto_login_token'] as String?,
    );
  }
}
