import 'package:blabla/services/ride_prefs_service.dart';
import 'package:blabla/ui/screens/ride_pref/widgets/ride_location_picker.dart';
import 'package:blabla/ui/screens/seat_selection/seat_selection_screen.dart';
import 'package:blabla/ui/theme/theme.dart';
import 'package:blabla/ui/widgets/actions/bla_button.dart';
import 'package:blabla/ui/widgets/display/bla_divider.dart';
import 'package:flutter/material.dart';
 
import '../../../../model/ride/locations.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import '../../../../utils/date_time_util.dart';
 
///
/// A Ride Preference From is a view to select:
///   - A depcarture location
///   - An arrival location
///   - A date
///   - A number of seats
///
/// The form can be created with an existing RidePref (optional).
///
class RidePrefForm extends StatefulWidget {
  // The form can be created with an optional initial RidePref.
  final RidePref? initRidePref;

  const RidePrefForm({super.key, this.initRidePref});

  @override
  State<RidePrefForm> createState() => _RidePrefFormState();
}

class _RidePrefFormState extends State<RidePrefForm> {
  Location? departure;
  late DateTime departureDate;
  Location? arrival;
  late int requestedSeats;



  // ----------------------------------
  // Initialize the Form attributes
  // ----------------------------------

  @override
  void initState() {
    super.initState();
    // TODO 
    departure = widget.initRidePref?.departure;
    departureDate = widget.initRidePref?.departureDate ?? DateTime.now();
    arrival = widget.initRidePref?.arrival;
    requestedSeats = widget.initRidePref?.requestedSeats ?? 1;
  }

  String get departureLabel => departure?.name ?? "Leaving from";
  String get arrivalLabel => arrival?.name ?? "Going to";
  String get dateLabel => DateTimeUtils.formatDateTime(departureDate);
  String get seatsLabel => "$requestedSeats passenger${requestedSeats>1? "s" : ""}";

  void chooseDate() async {
    final picked = await showDatePicker(
    context: context,
    firstDate: DateTime.now(),
    lastDate: DateTime.now().add(Duration(days: 365),));

    if (picked != null) {
      setState(() {
        departureDate = picked;
      });
    }
  }

  void chooseLocation({required bool isDeparture}) async {
    final result = await Navigator.push<Location>(
      context,
      MaterialPageRoute(builder: (_)=> RideLocationPicker(
        title: isDeparture ? "Leaving from" : "Going to",
      )
      ),
    );

    if (result != null) {
      setState(() {
        if (isDeparture) {
          departure = result;
        } else {
          arrival = result;
        }
      });
    }
  }

  void swapLocations() {
    if (departure == null || arrival == null) return;

    setState(() {
      final temp = departure;
      departure = arrival;
      arrival = temp;
    });
  }

  void onSearch(){
    final ridePref = RidePref(
      departure: departure!, 
      arrival: arrival!, 
      departureDate: departureDate, 
      requestedSeats: requestedSeats);

      // Save as current ride pref
      RidePrefService.currentRidePref = ridePref;

  }

  // ----------------------------------
  // Handle events
  // ----------------------------------
 

  // ----------------------------------
  // Compute the widgets rendering
  // ----------------------------------
  

  // ----------------------------------
  // Build the widgets
  // ----------------------------------
Widget _buildSearchButton(){
  return BlaButton(onPress: onSearch, label: 'Search', isPrimary: true);
}

Widget _buildField({
  required IconData icon, required String text, required VoidCallback onPressed}) {
  return TextButton(
    onPressed: onPressed,
    child: Row(
      children: [
        Icon(icon, color: BlaColors.neutralLighter),
        SizedBox(width: BlaSpacings.m),
        Text(text, style: BlaTextStyles.body.copyWith(color: BlaColors.neutralLighter),),
      ],
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
      Padding(
        padding: const EdgeInsets.all(BlaSpacings.s),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [ 
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildField(
                icon: Icons.circle_outlined, 
                text: departureLabel,
                onPressed: () => chooseLocation(isDeparture: true)),
                if (departure != null && arrival != null)
                IconButton(onPressed: swapLocations, icon: Icon(Icons.swap_vert, color: BlaColors.primary)),
                ],
              ),
                SizedBox(height: 16,),
                const BlaDivider(),
                SizedBox(height: 16,),
              _buildField(
                icon: Icons.circle_outlined, 
                text: arrivalLabel,
                onPressed: () => chooseLocation(isDeparture: false)),
                SizedBox(height: 16,),
                const BlaDivider(),
                SizedBox(height: 16,),
              _buildField(
                icon: Icons.calendar_today, 
                text: dateLabel,
                onPressed: chooseDate),
                SizedBox(height: 16,),
                const BlaDivider(),
                SizedBox(height: 16,),
              _buildField(
                icon: Icons.person,
                text: seatsLabel,
                onPressed: () async{
                  final result = await Navigator.push<int>(
                    context,
                    MaterialPageRoute(builder: (_) => SeatSelectionScreen(currentSeat: requestedSeats))
                  );
                  if (result != null){
                    setState(() {
                      requestedSeats = result;
                    });
                  }
                },

              ),
            SizedBox(height: BlaSpacings.m),
            _buildSearchButton(),
          ]
        ),
      ),
      // Positioned(
      //     right: 10,
      //     top: 15,
      //     child: InkWell(
      //       onTap: swapLocations,
      //       child: Icon(
      //         Icons.swap_vert,
      //         color: BlaColors.primary,
      //         size: 32,
      //       ),
      //     ),
      //   ),
      ]
    );
  }
}
