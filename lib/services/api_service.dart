import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = "https://newsapi.org/v2";
  static const String _apiKey = "85fcb60f9b8d4bf3b55768448f40a699";

  Future<List<dynamic>> fetchNews({String category = "general", String query = ""}) async {
    final url = Uri.parse(
      "$_baseUrl/top-headlines?country=us&category=$category&q=$query&apiKey=$_apiKey",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["articles"];
    } else {
      throw Exception("Failed to load news");
    }
  }
}


// "status": "ok",
// "totalResults": 11757,
// "articles": [
// {
// "source": {
// "id": null,
// "name": "Electrek"
// },
// "author": "Fred Lambert",
// "title": "Tesla influencers tried Elon Musk’s coast-to-coast self-driving, crashed before 60 miles",
// "description": "A duo of Tesla shareholder-influencers tried to complete Elon Musk’s coast-to-coast self-driving ride that he claimed Tesla would be able to do in 2017 and they crashed before making it about 60 miles.\n\n\n\n more…",
// "url": "http://electrek.co/2025/09/21/tesla-influencers-tried-elon-musk-coast-to-coast-self-driving-crashed-before-60-miles/",
// "urlToImage": "https://i0.wp.com/electrek.co/wp-content/uploads/sites/3/2025/09/Tesla-coast-to-coast-fail.png?resize=1200%2C628&quality=82&strip=all&ssl=1",
// "publishedAt": "2025-09-21T17:16:24Z",
// "content": "A duo of Tesla shareholder-influencers tried to complete Elon Musks coast-to-coast self-driving ride that he claimed Tesla would be able to do in 2017 and they crashed before making it about 60 miles… [+3895 chars]"
// },
// {
// "source": {
// "id": null,
// "name": "The-independent.com"
// },
// "author": "Brittany Miller",
// "title": "Elon Musk’s estranged daughter says she’s been ‘financially independent’ since March",
// "description": "Musk’s daughter, Vivian Wilson, recently spoke at the 2025 ‘Teen Vogue’ summit",
// "url": "https://www.the-independent.com/life-style/elon-musk-daughter-vivian-financially-independent-b2830866.html",
// "urlToImage": "https://static.the-independent.com/2025/09/21/17/50/MixCollage-21-Sep-2025-01-04-PM-9302.jpg?width=1200&height=800&crop=1200:800",
// "publishedAt": "2025-09-21T17:08:17Z",
// "content": "Your support helps us to tell the story\r\nFrom reproductive rights to climate change to Big Tech, The Independent is on the ground when the story is developing. Whether it's investigating the financia… [+3202 chars]"
// },