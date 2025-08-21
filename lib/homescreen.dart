import 'package:apod/landscape.dart';
import 'package:apod/material_button.dart';
import 'package:apod/toolbar_wrapper.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  final ToolbarWrapper toolbarWrapper;
  const Homescreen({super.key, required this.toolbarWrapper});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    widget.toolbarWrapper.fetchImageMetadata().then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    if (orientation != Orientation.portrait) {
      // While device is still in landscape, show a blank/loading widget
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
        appBar: AppBar(
          title: const Text('Astronomical Picture of the Day'),
          actions: [
            IconButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => LandscapeScreen(
                              toolbarWrapper: widget.toolbarWrapper)));
                },
                icon: const Icon(Icons.landscape_rounded))
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomMaterialButton(
                      buttonFunction: () async {
                        widget.toolbarWrapper.date = await showDatePicker(
                                context: context,
                                firstDate: DateTime(2000),
                                lastDate: DateTime.now()) ??
                            DateTime.now();
                        setState(() {});
                      },
                      buttonText: 'Choose Date'),
                  CustomMaterialButton(
                    buttonFunction: () {
                      setState(() {
                        widget.toolbarWrapper.updateFetched = false;
                      });
                      widget.toolbarWrapper
                          .fetchImageMetadata()
                          .then((_) => setState(() {}));
                    },
                    buttonText: 'Fetch',
                  ),
                  Flexible(
                      child: Text(
                          'Selected Day: ${widget.toolbarWrapper.getFormattedDate()}'))
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              (widget.toolbarWrapper.isFetched)
                  ? (widget.toolbarWrapper.imagePresent)
                      ? widget.toolbarWrapper.fetchImage(context)
                      : const Text('No image is present')
                  : const CircularProgressIndicator(
                      color: Colors.red,
                    ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomMaterialButton(
                      buttonFunction: () {
                        setState(() {
                          widget.toolbarWrapper.date = widget
                              .toolbarWrapper.date
                              .subtract(const Duration(days: 1));
                          widget.toolbarWrapper.updateFetched = false;
                        });
                        widget.toolbarWrapper
                            .fetchImageMetadata()
                            .then((_) => setState(() {}));
                      },
                      buttonText: 'Previous Day'),
                  CustomMaterialButton(
                      buttonFunction: () {
                        if (widget.toolbarWrapper.isBeforeToday()) {
                          setState(() {
                            widget.toolbarWrapper.date = widget
                                .toolbarWrapper.date
                                .add(const Duration(days: 1));
                            widget.toolbarWrapper.updateFetched = false;
                          });
                          widget.toolbarWrapper
                              .fetchImageMetadata()
                              .then((_) => setState(() {}));
                        }
                      },
                      buttonText: 'Next Day')
                ],
              )
            ],
          ),
        ));
  }
}
