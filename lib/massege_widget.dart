import 'package:flutter/material.dart';

class MessageWidget extends StatelessWidget {
  String massage;
  MainAxisAlignment mainAxisAlignment ;
  Color color;
  bool isOutcomeMassage;
  String imagePath;

  MessageWidget({required this.massage,
    required this.mainAxisAlignment,
    required this.color,
    this.imagePath = "",
    this.isOutcomeMassage = true
  });


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
              color:  color,
              borderRadius: BorderRadius.only(
                  topLeft: isOutcomeMassage ? Radius.zero :Radius.circular(16),
                  topRight: isOutcomeMassage ? Radius.circular(16) : Radius.zero,
                  bottomLeft:Radius.circular(16) ,
                  bottomRight:Radius.circular(16) ,

                 )
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(massage,style: TextStyle(color: Colors.white)),
              imagePath.isNotEmpty ? Image.asset(imagePath,width: 200,) : Container()
            ],
          )
        ),
      ],
    );
  }
}
