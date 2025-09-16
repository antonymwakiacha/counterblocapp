/*
Responsible for providing CounterCubit to CounterView (UI)

Use BlocProvider

*/

import 'package:counterblocapp/counter/counter_cubit.dart';
import 'package:counterblocapp/counter/counter_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(0),
      child: BlocListener<CounterCubit, int>(
        listener: (context, state) {
          //show pop up box when it reaches 10
          if (state == 10) {
            showDialog(
              context: context,
              builder: (context) =>
                  const AlertDialog(content: Text(" 10 reached!")),
            );
          } else {
            if (state == -10) {
              showDialog(
                context: context,
                builder:(context) =>
                  const AlertDialog(content: Text('-10 reached'),
                  ),
              );
            }
          }
        },

        child: const CounterView(),
      ),

      //child: const CounterView(),
    );
  }
}
