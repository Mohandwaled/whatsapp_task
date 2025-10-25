import 'package:flutter/material.dart';
import 'package:wats_app/massege_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor:Color(0xFF168C4B) ,
        title:Row(
          spacing: 8,               
          children: [
            CircleAvatar(radius: 18.5,
            backgroundImage: AssetImage("assets/image/profile_image1.png"),),
            Text("John Safwat",style: TextStyle(color: Colors.white),)
          ],
        ),
        leadingWidth: 30,
        leading: IconButton(onPressed: (){}, icon:Icon( Icons.arrow_back_ios_new,color: Colors.white,)),
        actions: [
          IconButton(onPressed: (){}, icon: ImageIcon(AssetImage("assets/icon_line/Union (Stroke).png"),color: Colors.white,),),
          IconButton(onPressed: (){}, icon: ImageIcon(AssetImage("assets/icon_line/video.png"),color: Colors.white,),),
          IconButton(onPressed: (){}, icon: ImageIcon(AssetImage("assets/icon_line/More-vertical.png"),color: Colors.white,),),
          
          
        ],

      ),
      body:Stack(
        children: [
          Image.asset("assets/image/back1.png",
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,),
          ListView(
            children: [
              MessageWidget(
                mainAxisAlignment: MainAxisAlignment.start,
                color: Color(0xFF168C4B),
                massage: "Hello !",
                isOutcomeMassage: true
                ,
              ),
              MessageWidget(
                mainAxisAlignment: MainAxisAlignment.end,
                color: Color(0xFF232D36),
                massage: "Hello !",
                isOutcomeMassage: false
                ,
              ),
              MessageWidget(
                mainAxisAlignment: MainAxisAlignment.start,
                color: Color(0xFF168C4B),
                massage: "Hey! Have you ever thought\n "
                    "about how random moments \n"
                    " can sometimes turn into the \n "
                    "best memories? It’s like the \n "
                    "universe loves to surprise us \n "
                    "when we least expect it!",
                isOutcomeMassage: true
                ,
              ),
              MessageWidget(
                mainAxisAlignment: MainAxisAlignment.start,
                color: Color(0xFF168C4B),
                massage: "",
                isOutcomeMassage: true,
                imagePath: "assets/image/route.png",

              ),
              MessageWidget(
                mainAxisAlignment: MainAxisAlignment.end,
                color: Color(0xFF232D36),
                massage: "what a Great Content Tp learn \n Flutter",
                isOutcomeMassage: false
                ,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderSide: const BorderSide(color: Color(0xFF168C4B),width: 1.0) ,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          border: OutlineInputBorder(
                            borderRadius:BorderRadius.circular(30),
                            borderSide: const BorderSide(color: Color(0xFF168C4B),width: 1.0) ,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide:const BorderSide(color: Color(0xFF168C4B),width: 1.0) ,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          suffixIcon:  IconButton(onPressed: (){},
                              icon:ImageIcon(AssetImage("assets/icon_line/Send.png"),
                                color: Colors.white,) ),
                          prefixIcon: IconButton(onPressed: (){},
                              icon:ImageIcon(AssetImage("assets/icon_line/Camera.png"),
                                color: Colors.white,) ),
                          hintText: "Type a massage ....",
                          hintStyle: TextStyle(color: Colors.white)
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      margin: EdgeInsets.only(left: 8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF168C4B),
                        // borderRadius: BorderRadius.circular(100),
                      ),
                      child:
                      IconButton(onPressed: (){}, icon: ImageIcon(AssetImage("assets/icon_line/Mic.png"),
                          color: Colors.white)),
                    )
                  ],
                ),
              )



            ],
          ),


        ],
      ),
    );
  }
}
