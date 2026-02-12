import 'package:blabla/ui/theme/theme.dart';
import 'package:flutter/material.dart';
import '../../../../model/ride/locations.dart';
import '../../../../services/locations_service.dart';

class RideLocationPicker extends StatefulWidget {
  final String title;

  const RideLocationPicker({super.key, required this.title});

  @override
  State<RideLocationPicker> createState() => _RideLocationPickerState();
}

class _RideLocationPickerState extends State<RideLocationPicker> {
  final TextEditingController searchController = TextEditingController();
  List<Location> results = [];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void search(String query) {
    final term = query.trim().toLowerCase();

    setState(() {
      results = term.isEmpty
          ? []
          : LocationsService.availableLocations
              .where((loc) =>
                  loc.name.toLowerCase().contains(term) ||
                  loc.country.name.toLowerCase().contains(term))
              .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
        icon: Icon(Icons.arrow_back_ios),
        onPressed: () => Navigator.pop(context),
       )
        , title: _buildSearchBar()
      ),
      body: Column(
        children: [
          // _buildSearchBar(),
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(BlaSpacings.s),
      child: TextField(
        controller: searchController,
        onChanged: search,
        autofocus: true,
        decoration: const InputDecoration(
        hintText: 'Station Road or The Bridge Cafe',        
        ),
      ),
    );
  }

  Widget _buildResults() {
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final loc = results[index];
        return ListTile(
          leading: const Icon(Icons.location_on_outlined),
          title: Text(loc.name),
          subtitle: Text(loc.country.name),
          onTap: () => Navigator.of(context).pop(loc),
        );
      },
    );
  }
}
