import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttermap/utiles/widgets/gap.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:fluttermap/utiles/widgets/mapType_widget.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_bloc.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_event.dart';
import 'package:fluttermap/controller/map_controller_bloc/map_state.dart';
// ignore_for_file: non_constant_identifier_names

void BotomSheetWidget(BuildContext context) {
  final mapBloc = context.read<MapBloc>();
  showModalBottomSheet(
    context: context,
    builder: (con) {
      return BlocProvider.value(
        value: mapBloc,
        child: BlocBuilder<MapBloc, MapState>(
          builder: (con, state) {
            return Container(
              padding: EdgeInsets.all(10),
              height: MediaQuery.of(context).size.height * 0.5,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Map type",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Gap(h: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MaptypeWidget(
                        img: "assets/3YZrJ.png",
                        titel: "Default",
                        isColor: state.mapType == MapType.normal,
                        onTap: () {
                          context.read<MapBloc>().add(
                            MapTypeUpdateEvent(MapType.normal),
                          );
                          print(state.mapType);
                        },
                      ),
                      MaptypeWidget(
                        img: "assets/howcanyousee.png",
                        titel: "Satellite",
                        isColor: state.mapType == MapType.hybrid,
                        onTap: () {
                          context.read<MapBloc>().add(
                            MapTypeUpdateEvent(MapType.hybrid),
                          );
                          print(state.mapType);
                        },
                      ),
                      MaptypeWidget(
                        img: "assets/terrain.png",
                        titel: "Terrain",
                        isColor: state.mapType == MapType.terrain,
                        onTap: () {
                          context.read<MapBloc>().add(
                            MapTypeUpdateEvent(MapType.terrain),
                          );
                          print(state.mapType);
                        },
                      ),
                    ],
                  ),
                  Gap(h: 20),
                  Text(
                    "Map details",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}
