import 'package:flutter/material.dart';
import '../../theme/theme.dart';

class SeatSelectionScreen extends StatefulWidget {
  final int currentSeat;

  const SeatSelectionScreen({super.key, required this.currentSeat,});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  late int seat;

  static const int minSeat = 1;
  static const int maxSeat = 4; //limit seat as instruction optional

  @override
  void initState() {
    super.initState();
    seat = widget.currentSeat;
  }

  void onAdd() {
    if (seat < maxSeat) {
      setState(() {
        seat++;
      });
    }
  }

  void onMinus() {
    if (seat > minSeat) {
      setState(() {
        seat--;
      });
    }
  }

  void onNext() {
    Navigator.pop<int>(context, seat);
  }

  bool get isMinusDisabled => seat == minSeat;
  bool get isAddDisabled => seat == maxSeat;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(onTap: (){
          Navigator.pop(context);
        }, child: Icon(Icons.clear)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(BlaSpacings.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: BlaSpacings.m),
            Text(
              "Number of seats to book",
              style: BlaTextStyles.heading
                  .copyWith(color: BlaColors.neutralDark),
            ),

            const SizedBox(height: BlaSpacings.l),

            Container(
              padding: const EdgeInsets.symmetric(
                vertical: BlaSpacings.m),
                color: BlaColors.white,
             
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  /// Minus Button
                  GestureDetector(
                    onTap: isMinusDisabled ? null : onMinus,
                    child: Icon(
                      Icons.remove_circle_outline,
                      color: BlaColors.primary,
                      size: 32,
                    ),
                  ),

                  /// Seat Number
                  Text(
                    seat.toString(),
                    style: BlaTextStyles.heading
                        .copyWith(color: BlaColors.neutralDark),
                  ),

                  /// Add Button
                  GestureDetector(
                    onTap: isAddDisabled ? null : onAdd,
                    child: Icon(
                      Icons.add_circle_outline,
                      color: BlaColors.primary,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      /// Next Button
      floatingActionButton: FloatingActionButton(
        onPressed: onNext,
        backgroundColor: BlaColors.primary,
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
