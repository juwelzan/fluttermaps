import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttermap/utiles/widgets/gap.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:fluttermap/utiles/widgets/botom_sheet_widget.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_bloc.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_event.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_state.dart';
// ignore_for_file: prefer_const_constructors_in_immutables

// ignore_for_file: must_be_immutable

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  GoogleMapController? mapController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Live Map")),
      body: BlocBuilder<MapBloc, MapState>(
        builder: (conte, state) {
          return Stack(
            children: [
              Positioned.fill(
                child: GoogleMap(
                  mapType: state.mapType,
                  initialCameraPosition: const CameraPosition(
                    target: LatLng(0, 0),
                    zoom: 14,
                  ),
                  onMapCreated: (controller) {
                    context.read<MapBloc>().controller = controller;
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  trafficEnabled: true,
                  zoomControlsEnabled: false,
                  polylines: state.polyline,
                ),
              ),
              Positioned(
                top: 40,
                right: 10,
                child: IconButton(
                  onPressed: () {
                    BotomSheetWidget(context);
                  },
                  icon: const Icon(Icons.layers_rounded, size: 40),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<MapBloc>().add(CurrentlocationEvent());
            },
            child: Lottie.asset("assets/Location Pin.json"),
          ),
          Gap(w: 10),
          FloatingActionButton(
            onPressed: () {
              context.read<MapBloc>().add(LocationStrieamEvent());
            },
            child: Lottie.asset("assets/Locate GPS.json"),
          ),
        ],
      ),
    );
  }
}
