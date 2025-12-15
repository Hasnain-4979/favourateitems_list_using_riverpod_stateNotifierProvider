import 'package:favourates_list/items_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favourateList = ref.watch(favouriteProvider);
     return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              ref.read(favouriteProvider.notifier).favourite(value);
            },
            itemBuilder: (context) {
              return const [
                PopupMenuItem(
                  value: 'All', 
                  child: Text('All'),
                  ),
                  PopupMenuItem(
                    value: 'Favourite',
                    child: Text('Favourite')
                ),
              ];
            },
            ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                hintText: "Search",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                  ref.read(favouriteProvider.notifier).filterList(value);
              },
            ),
            Expanded(
              child: ListView.builder(
                itemCount: favourateList.filterItems.length,
                itemBuilder: (context, index) {
                  final item = favourateList.filterItems[index];
                    return ListTile(
                      title: Text(item.name),
                      trailing: IconButton(onPressed: (){
                       ref.read(favouriteProvider.notifier).toggleFavourite(item.id);
                      }, icon: Icon(item.favourite ? Icons.favorite : Icons.favorite_border_outlined),
                      ),
                  );
                },
              )
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          ref.read(favouriteProvider.notifier).addItem();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
