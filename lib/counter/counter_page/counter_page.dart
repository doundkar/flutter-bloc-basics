import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/counter/counter_bloc.dart';
import 'package:flutter_bloc_demo/counter/counter_event.dart';
import 'package:flutter_bloc_demo/counter/counter_state.dart';

// BlocConsumer
class CounterPage extends StatelessWidget {
  int counter = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Counter app using bloc')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocConsumer<CounterBloc,CounterState>(
              builder: (context, state) {
                if (state is CounterInitialState) {
                  return Text(state.count.toString(), style: TextStyle());
                } else if (state is CounterIncrementState) {
                  return Text(state.incount.toString(), style: TextStyle());
                } else if (state is CounterDecrementState) {
                  return Text(state.decount.toString(), style: TextStyle());
                } else {
                  return Container();
                }
              },
              listener: (context, state) {
                if (state is CounterIncrementState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Increment button tap')),
                  );
                } else if (state is CounterDecrementState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Decrement button tap')),
                  );
                }
              },
            ),

            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    BlocProvider.of<CounterBloc>(
                      context,
                    ).add(CounterIncrementEvent(intCount: counter++));
                  },
                  child: Text("+", style: TextStyle()),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (counter != 0) {
                      BlocProvider.of<CounterBloc>(
                        context,
                      ).add(CounterDecrementEvent(decCount: counter--));
                    }
                  },
                  child: Text('-', style: TextStyle()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// // BlocBuilder and BlocListener 
// class CounterPage extends StatelessWidget {
//   int counter = 0;
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<CounterBloc, CounterState>(
//       listener: (context, state) 
//       {
//         if(state is CounterIncrementState){
       
//           ScaffoldMessenger.of(context).showSnackBar(   SnackBar(content: Text('Increment button tap'),));
//         }else if(state is CounterDecrementState){
       
//           ScaffoldMessenger.of(context).showSnackBar(   SnackBar(content: Text('Decrement button tap'),));
//         }
//       },
//       child: Scaffold(
//         appBar: AppBar(title: Text('Counter app using bloc')),
//         body: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               BlocBuilder<CounterBloc, CounterState>(
//                 builder: (context, state) {
//                   if (state is CounterInitialState) {
//                     return Text(state.count.toString(), style: TextStyle());
//                   } else if (state is CounterIncrementState) {
//                     return Text(state.incount.toString(), style: TextStyle());
//                   } else if (state is CounterDecrementState) {
//                     return Text(state.decount.toString(), style: TextStyle());
//                   } else {
//                     return Container();
//                   }
//                 },
//               ),

//               const SizedBox(height: 50),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   ElevatedButton(
//                     onPressed: () {
//                       BlocProvider.of<CounterBloc>(
//                         context,
//                       ).add(CounterIncrementEvent(intCount: counter++));
//                     },
//                     child: Text("+", style: TextStyle()),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//                       if (counter != 0) {
//                         BlocProvider.of<CounterBloc>(
//                           context,
//                         ).add(CounterDecrementEvent(decCount: counter--));
//                       }
//                     },
//                     child: Text('-', style: TextStyle()),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
