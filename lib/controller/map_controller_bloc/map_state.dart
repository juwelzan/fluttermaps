import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

enum StateType { currentLocation, streamLocation }

class MapState {
  final StateType stateType;
   GoogleMapController ? googleMapController;
  final Set<Polyline>  polyline;
  final MapType mapType;
  final Position? streamPosition;
  final Position? currentPosition;
  MapState({
    this.streamPosition,
    this.currentPosition,
    this.mapType = MapType.normal,
    this.stateType = StateType.currentLocation,
    this.googleMapController,
    this.polyline =const {}
  });
  MapState copyWith({
    Position? strieamPosition,
    Position? currentPosition,
    MapType? mapType,
    StateType? stateType,
    GoogleMapController? googleMapController,
    Set<Polyline>? polyline
  }) {
    return MapState(
      currentPosition: currentPosition ?? this.currentPosition,
      streamPosition: strieamPosition ?? this.streamPosition,
      mapType: mapType ?? this.mapType,
      stateType: stateType ?? this.stateType,
      googleMapController: googleMapController ?? this.googleMapController,
      polyline: polyline ?? this.polyline
    );
  }
}
