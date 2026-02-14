import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fluttermap/service/permission_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_event.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_state.dart';
// ignore_for_file: unused_field

// ignore_for_file: prefer_final_fields

// ignore_for_file: unused_element

class MapBloc extends Bloc<MapEvent, MapState> {
  StreamSubscription? _subscription;
  GoogleMapController? controller;
  List<LatLng> _latlog = [];

  MapBloc() : super(MapState()) {
    on<CurrentlocationEvent>(getCurrentLocation);
    on<LocationStrieamEvent>(getCurrentLocationStream);
    on<MapTypeUpdateEvent>(_mapTypeUpdatr);
    on<StateTypeUpdateEvent>(_statetypeUpdate);
  }

  void getCurrentLocation(
    CurrentlocationEvent event,
    Emitter<MapState> emit,
  ) async {
    bool isOk = await PermissionService.instance.userLocationPermission();

    if (isOk) {
      await _subscription?.cancel();
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
      );

      await controller?.animateCamera(
        duration: Duration(seconds: 4),
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(position.latitude, position.longitude),
            bearing: position.heading,
            zoom: 10,
          ),
        ),
      );
      emit(state.copyWith(polyline: {}));
    }
  }

 Future<void> getCurrentLocationStream(
    LocationStrieamEvent event,
    Emitter<MapState> emit,
  ) async {
    bool isOk = await PermissionService.instance.userLocationPermission();

    if (isOk) {

      await _subscription?.cancel();
      _latlog.clear();


      await emit.forEach<Position>(
        Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 5,
          ),
        ),
        onData: (position) {
          final currentLatLng = LatLng(position.latitude, position.longitude);
          _latlog.add(currentLatLng);


          controller?.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(
                target: currentLatLng,
                bearing: position.heading,
                tilt: 45,
                zoom: 16,
              ),
            ),
          );


          return state.copyWith(
            polyline: {
              Polyline(
                polylineId: const PolylineId('tracking_route'),
                points: List.from(_latlog),
                color: const Color(0xFF2196F3),
                width: 5,
                jointType: JointType.round,
                startCap: Cap.roundCap,
                endCap: Cap.roundCap,
              ),
            },
            strieamPosition: position,
          );
        },
        onError: (error, stackTrace) {
          print("Error: $error");
          return state; 
        },
      );
    }
  }

  Future<void> _mapTypeUpdatr(MapTypeUpdateEvent event, Emitter emit) async {
    emit(state.copyWith(mapType: event.mapType));
  }

  Future<void> _statetypeUpdate(
    StateTypeUpdateEvent event,
    Emitter emit,
  ) async {
    if (state.stateType == StateType.currentLocation) {
      emit(state.copyWith(stateType: StateType.streamLocation));
    } else {
      emit(state.copyWith(stateType: StateType.currentLocation));
    }

    print(state.stateType);
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
