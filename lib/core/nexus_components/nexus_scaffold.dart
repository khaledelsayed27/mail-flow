import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';
import 'package:mail_flow/core/nexus_components/nexus_powered_by.dart';

class NexusScaffold extends StatelessWidget {
  final List<Widget> widgetsList;
  final String? logo;
  const NexusScaffold({super.key, required this.widgetsList, this.logo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              child: Container(
                height: 400,
                decoration: const BoxDecoration(color: MyColors.myBlue),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child:
                        logo != null
                            ? Image.network(
                              logo!,
                              fit: BoxFit.contain,
                              scale: .5,
                              height: 200,
                              width: 200,
                            )
                            : Image.asset(
                              'assets/images/laptop.png',
                              fit: BoxFit.contain,
                              scale: .5,
                              height: 200,
                              width: 200,
                            ),
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            top: 150,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    height: MediaQuery.of(context).size.height * 0.8,
                    padding: const EdgeInsets.only(
                      right: 20,
                      left: 20,
                      top: 30,
                      bottom: 10,
                    ),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                      //boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/Logo.png'),
                          const SizedBox(height: 20),
                          ...widgetsList,
                          SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                  NexusPoweredBy(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
