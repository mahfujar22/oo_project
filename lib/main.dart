import 'package:flutter/material.dart';
import 'package:project/timer_completed_dialog_screen.dart';

import 'eaditing_adjuestd_value.dart';
import 'eaditing_eiten_value.dart';
import 'eaditing_spacial_button.dart';
import 'noise_metter_screen.dart';
import 'ongoing_timer_screen.dart';

void main(){
  runApp(MyApp());
}




class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    // home: EditAdjustedValuesScreen(),
   //  home: EditEitanValuesScreen (),
    // home: EditSpecialButtonDialog(),
     // home: OngoingTimerScreen(),
      //home: TimerCompletedDialog(),
      home: NoiseMeterScreen(),
    );
  }
}


