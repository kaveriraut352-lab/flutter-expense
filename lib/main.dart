// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'app.dart';
// import 'features/splash/bloc/splash_bloc.dart';
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(BlocProvider(create: (BuildContext context)=> SplashBloc(),
//   child: const MyApp(),));
// }
import 'package:expense/CounterApp/counter_bloc.dart';
import 'package:expense/CounterApp/counter_event.dart';
import 'package:expense/CounterApp/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BLoC Counter',
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => CounterBloc(),
        child: const CounterScreen(),
      ),
    );
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff667eea),
              Color(0xff764ba2),
            ],
          ),
        ),

        child: SafeArea(
          child: BlocListener<CounterBloc, CounterState>(
            listener: (context, state) {
              if (state is CounterReset) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Row(
                      children: [
                        Icon(
                          Icons.refresh,
                          color: Colors.white,
                        ),
                        SizedBox(width: 10),
                        Text('Counter has been reset!'),
                      ],
                    ),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                );
              }
            },

            child: BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                int value = state.counter;

                return Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [

                      // HEADER
                      const SizedBox(height: 20),

                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.bolt,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'BLoC Counter',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'State Management Demo',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),

                      const Spacer(),

                      // COUNTER CARD
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 20,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),

                        child: Column(
                          children: [

                            const Text(
                              'CURRENT VALUE',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                                letterSpacing: 2,
                              ),
                            ),

                            const SizedBox(height: 25),

                            // CIRCLE
                            Container(
                              height: 190,
                              width: 190,

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xff667eea),
                                    Color(0xff764ba2),
                                  ],
                                ),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 15,
                                    offset: Offset(0, 8),
                                  ),
                                ],
                              ),

                              child: Center(
                                child: Text(
                                  '$value',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 70,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 25),

                            // PROGRESS
                            LinearProgressIndicator(
                              value: value / 10,
                              minHeight: 10,
                              borderRadius:
                              BorderRadius.circular(10),
                              backgroundColor: Colors.grey.shade200,
                            ),

                            const SizedBox(height: 10),

                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                              children: const [
                                Text(
                                  '0',
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  'Maximum: 10',
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 25),

                            // MAXIMUM MESSAGE
                            if (value == 10)
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),

                                decoration: BoxDecoration(
                                  color: Colors.orange.shade50,
                                  borderRadius:
                                  BorderRadius.circular(12),
                                ),

                                child: const Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.warning_amber_rounded,
                                      color: Colors.orange,
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Maximum limit reached',
                                      style: TextStyle(
                                        color: Colors.orange,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),

                      const Spacer(),

                      // BUTTONS
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: [

                          // DECREMENT
                          _counterButton(
                            context,
                            icon: Icons.remove,
                            label: 'Decrease',
                            enabled: value > 0,
                            onPressed: () {
                              context
                                  .read<CounterBloc>()
                                  .add(Decrement());
                            },
                          ),

                          const SizedBox(width: 15),

                          // INCREMENT
                          _counterButton(
                            context,
                            icon: Icons.add,
                            label: 'Increase',
                            enabled: value < 10,
                            onPressed: () {
                              context
                                  .read<CounterBloc>()
                                  .add(Increment());
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // RESET
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context
                                .read<CounterBloc>()
                                .add(Reset());
                          },

                          icon: const Icon(
                            Icons.refresh,
                            color: Colors.white,
                          ),

                          label: const Text(
                            'RESET COUNTER',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),

                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            Colors.black.withOpacity(0.25),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(18),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'UI → Event → BLoC → State → UI',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  static Widget _counterButton(
      BuildContext context, {
        required IconData icon,
        required String label,
        required bool enabled,
        required VoidCallback onPressed,
      }) {
    return SizedBox(
      width: 150,
      height: 60,

      child: ElevatedButton(
        onPressed: enabled ? onPressed : null,

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xff667eea),
          disabledBackgroundColor: Colors.white38,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}