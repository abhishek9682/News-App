import 'package:flutter/material.dart';
import 'Authorization/Login user.dart';
import 'Splash screen.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter News App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const Login_user(),
      debugShowCheckedModeBanner: false,
    );
  }
}


//
// class NewsPage extends StatefulWidget {
//   const NewsPage({super.key});
//
//   @override
//   State<NewsPage> createState() => _NewsPageState();
// }
//
// class _NewsPageState extends State<NewsPage> {
//   final String apiKey = "85fcb60f9b8d4bf3b55768448f40a699"; // your key
//   List articles = [];
//   bool loading = true;
//   String query = "apple"; // default search
//
//   @override
//   void initState() {
//     super.initState();
//     fetchNews();
//   }
//
//   Future<void> fetchNews() async {
//     setState(() => loading = true);
//     final url =
//         "https://newsapi.org/v2/everything?q=$query&sortBy=publishedAt&apiKey=$apiKey";
//
//     final response = await http.get(Uri.parse(url));
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       setState(() {
//         articles = data["articles"];
//         loading = false;
//       });
//     } else {
//       setState(() => loading = false);
//       print("Error: ${response.statusCode} - ${response.body}");
//     }
//   }
//
//   String formatDate(String date) {
//     try {
//       final parsed = DateTime.parse(date);
//       return DateFormat("dd MMM, yyyy • hh:mm a").format(parsed.toLocal());
//     } catch (e) {
//       return "";
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Flutter News"),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh),
//             onPressed: fetchNews,
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // 🔍 Search Bar
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: "Search news...",
//                 prefixIcon: const Icon(Icons.search),
//                 border:
//                 OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//               onSubmitted: (value) {
//                 if (value.isNotEmpty) {
//                   setState(() => query = value);
//                   fetchNews();
//                 }
//               },
//             ),
//           ),
//
//           // 📰 News List
//           Expanded(
//             child: loading
//                 ? const Center(child: CircularProgressIndicator())
//                 : articles.isEmpty
//                 ? const Center(child: Text("No news found"))
//                 : ListView.builder(
//               itemCount: articles.length,
//               itemBuilder: (context, index) {
//                 final article = articles[index];
//                 return Card(
//                   margin: const EdgeInsets.all(8),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(15),
//                   ),
//                   elevation: 3,
//                   child: InkWell(
//                     borderRadius: BorderRadius.circular(15),
//                     onTap: () async {
//                       final url = Uri.parse(article["url"] ?? "");
//                       if (await canLaunchUrl(url)) {
//                         await launchUrl(url,
//                             mode: LaunchMode.externalApplication);
//                       }
//                     },
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // 🖼 Image
//                         if (article["urlToImage"] != null)
//                           ClipRRect(
//                             borderRadius: const BorderRadius.vertical(
//                                 top: Radius.circular(15)),
//                             child: Image.network(
//                               article["urlToImage"],
//                               height: 200,
//                               width: double.infinity,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//
//                         // 📄 Text Content
//                         Padding(
//                           padding: const EdgeInsets.all(12.0),
//                           child: Column(
//                             crossAxisAlignment:
//                             CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 article["title"] ?? "No Title",
//                                 style: const TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               const SizedBox(height: 6),
//                               Text(
//                                 article["description"] ??
//                                     "No Description",
//                                 maxLines: 3,
//                                 overflow: TextOverflow.ellipsis,
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey[700],
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               Row(
//                                 mainAxisAlignment:
//                                 MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     article["source"]["name"] ?? "",
//                                     style: TextStyle(
//                                       color: Colors.blue[700],
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   Text(
//                                     formatDate(
//                                         article["publishedAt"] ?? ""),
//                                     style: TextStyle(
//                                         color: Colors.grey[600],
//                                         fontSize: 12),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
