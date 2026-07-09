import 'package:flutter/material.dart';
import 'package:mail_flow/core/my_colors.dart';

class NexusHomeScaffold extends StatelessWidget {
  const NexusHomeScaffold({super.key, required this.widgetsList, this.appBar});
  final List<Widget> widgetsList;
  final PreferredSizeWidget? appBar;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: appBar,
      // floatingActionButton: FloatingActionButton(
      //   shape: RoundedRectangleBorder(
      //     borderRadius: BorderRadius.circular(16),
      //   ),
      //   backgroundColor: MyColors.myBlue,
      //   onPressed: () {
      //     showDialog(
      //       context: context,
      //       builder: (_) => RequestAlertdialog(),
      //     );
      //   },
      //   child: const Icon(Icons.add_box, color: Colors.white),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * .88,
              child: _background(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _background() {
    return Stack(
      children: [
        Positioned(
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
            child: Container(height: 400, color: MyColors.myBlue),
          ),
        ),
        Positioned.fill(
          top: 10,
          child: Container(
            padding: const EdgeInsets.only(right: 15, left: 15, top: 30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [...widgetsList],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
