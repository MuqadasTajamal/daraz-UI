// import 'package:flutter/material.dart';
// import 'package:flutter_store/controller/provider/store_provider.dart';
// import 'package:provider/provider.dart';

// class StoreScreen extends StatefulWidget {
//   const StoreScreen({super.key});

//   @override
//   State<StoreScreen> createState() => _StoreScreenState();
// }

// class _StoreScreenState extends State<StoreScreen> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     var p = context.read<StoreProvider>();
//     p.getproducts(context);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Builder(
//         builder: (context) {
//           var provider = context.watch<StoreProvider>();
//           return provider.products == null
//               ? CircularProgressIndicator()
//               : GridView.builder(
//                 itemCount: provider.products.length,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisSpacing: 10,
//                   mainAxisSpacing: 10,
//                   childAspectRatio: 0.7,
//                   crossAxisCount: 4,
//                 ),
//                 itemBuilder: (context, index) {
//                   return Container(
//                     color: const Color.fromARGB(255, 136, 134, 130),
//                     child: Column(
//                       children: [
//                         Image.network(
//                           provider.products[index]["image"],
//                           height: 150,
//                         ),
//                         SizedBox(height: 10),
//                         Text(provider.products[index]["title"]),
//                         SizedBox(height: 10),

//                         Text(provider.products[index]["price"].toString()),
//                         SizedBox(height: 10),

//                         Text(provider.products[index]["category"]),
//                       ],
//                     ),
//                   );
//                 },
//               );
//         },
//       ),
//     );
//   }
// }

import "package:flutter/material.dart";

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Column(children: [
     
      ],));
  }
}
