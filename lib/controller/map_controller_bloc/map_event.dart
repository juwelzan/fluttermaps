import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapEvent {}

class CurrentlocationEvent extends MapEvent {}

class LocationStrieamEvent extends MapEvent {}

class MapTypeUpdateEvent extends MapEvent {
  final MapType mapType;
  MapTypeUpdateEvent(this.mapType);
}

class StateTypeUpdateEvent extends MapEvent {}
