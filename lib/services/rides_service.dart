import '../dummy_data/dummy_data.dart';
import '../model/ride/locations.dart';
import '../model/ride/ride.dart';
import '../model/ride_pref/ride_pref.dart';

class RidesService {
  static List<Ride> allRides = fakeRides; //TO DO

  /// Filter rides by departure location
  static List<Ride> filterByDeparture(String departure) {
    return allRides.where((ride) => ride.departure == departure).toList();
  }



  //
  //  filter the rides starting for the given requested seat number
  //
  static List<Ride> _filterBySeatRequested(
    List<Ride> rides,
    int requestedSeat,
  ) {
    return [
      allRides.where((rides) => ride.seatRequested == _filterBySeatRequested(rides, requestedSeat))
    ];
  }

  //
  //  filter the rides   with several optional criteria (flexible filter options)
  //
  static List<Ride> filterBy({Location? departure, int? seatRequested}) {
    return [];
  }

}