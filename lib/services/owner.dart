import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kost_hunter/services/url.dart';
import 'package:kost_hunter/models/login_user.dart';
import 'package:kost_hunter/models/response_data_map.dart';

class UserService {

  Future<ResponseDataMap> registerUser(Map<String, dynamic> data) async {
    var uri = Uri.parse(Url.baseurl + "register");
    var register = await http.post(uri, body: data);

    if (register.statusCode == 200) {
      var body = json.decode(register.body);
      if (body["status"] == true) {
        return ResponseDataMap(
            status: true, message: "Sukses daftar", data: body);
      } else {
        var message = '';
        for (String key in body["message"].keys) {
          message += body["message"][key][0].toString() + '\n';
        }
        return ResponseDataMap(status: false, message: message, data: body);
      }
    } else {
      return ResponseDataMap(
        status: false,
        message: "Gagal daftar ${register.statusCode}",
        data: data,
      );  
    }
  }

  Future<ResponseDataMap> loginUser(Map<String, dynamic> dataSend) async {
    var uri = Uri.parse(Url.baseurl + "login");
    Map <String, String> headers = {
      "MakerID" : '15'

    };
      
    
    var login = await http.post(uri, body: dataSend, headers: headers);

    if (login.statusCode == 200) {
      var body = json.decode(login.body);

      if (body["access_token"] != "") {
        LoginUser userLogin = LoginUser(
          email: body["user"]["email"],
          password: dataSend["password"],
          token: body["access_token"],
        );

        await userLogin.saveToPrefs();

        return ResponseDataMap(
          status: true,
          message: "Sukses login owner",
          data: body,
        );
      } else {
        return ResponseDataMap(
          status: false,
          message: "Email dan password salah",
        );
      }
    } else {
      return ResponseDataMap(
        status: false,
        message: "Gagal login owner dengan code error ${login.statusCode}",
      );
    }
  }
}
