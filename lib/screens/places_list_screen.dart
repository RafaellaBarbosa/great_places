import 'package:flutter/material.dart';
import 'package:great_places/providers/great_places.dart';
import 'package:great_places/utils/app_routes.dart';
import 'package:provider/provider.dart';

class PlacesListScreen extends StatelessWidget {
  const PlacesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meus Lugares'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.placeForm);
            },
          ),
        ],
      ),
      body: FutureBuilder(
        future: Provider.of<GreatPlaces>(context, listen: false).loadPlaces(),
        builder: (context, snapshot) {
          return Consumer<GreatPlaces>(
            child: const Center(child: Text('Nenhum local cadastrado')),
            builder: (context, greatPlaces, child) {
              if (greatPlaces.itemsCount == 0) {
                return child!;
              }
              return ListView.builder(
                itemCount: greatPlaces.itemsCount,
                itemBuilder: (ctx, i) => ListTile(
                  leading: CircleAvatar(
                    backgroundImage: FileImage(
                      greatPlaces.itemByIndex(i).image,
                    ),
                    
                  ),
                  title: Text(greatPlaces.itemByIndex(i).title),
                  subtitle: Text(
                    greatPlaces.itemByIndex(i).location.address ??
                        'Sem endereço',
                  ),
                  // onTap: () {
                  //   Navigator.of(context).pushNamed(
                  //     AppRoutes.placeDetail,
                  //     arguments: greatPlaces.itemByIndex(i),
                  //   );
                  // },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
