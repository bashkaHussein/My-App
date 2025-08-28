class User {
  late final String id,
      fullname,
      username,
      password,
      phone,
      // type,
      status,
      token;
  // final String type;

  User.fromJson(Map<String, dynamic> json) {
    this.token = json['token'];
    this.id = json['data']['id'];
    this.fullname = json['data']['fullname'];
    this.username = json['data']['username'];
    this.password = json['data']['password'];
    this.phone = json['data']['phone'];
    // this.type = json['data']['type'];
    this.status = json['data']['status'];
    //  this.id =json ['data']['id'];
  }
}


// {"id":10,"fullname":"Bashka","username":"yoonis","password":"222","phone":"617899833","type":"user","status":"active","date":"2025-07-26 10:18:41"}}