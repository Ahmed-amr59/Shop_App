import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rest_apis/Screens/LoginScreen/LoginScreen.dart';
import 'package:rest_apis/SharedPreferences/SharedPreferences.dart';
import 'package:rest_apis/Themes/AppThemes.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key});

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  var pageController = PageController();
  bool isLast =false;
  @override
  Widget build(BuildContext context) {
    List<Widget> onBoardingComponents = [
      buildOnBoardingItem(
          imageUrl: "lib/assets/images/1.png",
          title: "Welcome to Ahmed Shop",
          description: "Your new favorite destination for discovering the latest trends and exclusive products, handpicked and ready for you.",
          context: context),
      buildOnBoardingItem(
          imageUrl: "lib/assets/images/2.png",
          title: "Curated Just For You",
          description: "Our smart feed learns your style! Get personalized recommendations, early access to sales, and deals you won't find anywhere else.",
          context: context),
      buildOnBoardingItem(
          imageUrl: "lib/assets/images/ahmedshop.jpg",
          title: "Ready to Start Saving",
          description: "Join Ahmed Shop today for easy one-tap checkout, fast shipping, and seamless tracking of all your orders",
          context: context),
    ];
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Center(
                child: TextButton(
              child: Text(
                "SKIP",
                style: TextStyle(color: defaultColor),
              ),
              onPressed: () {
                CacheHelper.putData(key: "onBoarding", value: false).then((value){
                  print(value);
                  print( CacheHelper.getData(key: "onBoarding"));
                });


                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>Loginscreen()), (route) => false,);
              },
            )),
          ),
        ],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                itemBuilder: (context, index) {
                  return onBoardingComponents[index];
                },
                controller: pageController,
                physics: BouncingScrollPhysics(),
                itemCount: 3,
                onPageChanged: (index) {
                  if(index==onBoardingComponents.length-1){
                    setState(() {
                      isLast=true;
                    });
                  }
                  else{
                    setState(() {
                      isLast=false;
                    });
                  }
                },
              ),
            ),
            SizedBox(
              height: 50,
            ),
            Row(
              children: [
                SmoothPageIndicator(
                  controller: pageController,
                  count: onBoardingComponents.length,
                  effect: SlideEffect(
                      spacing: 8.0,
                      radius: 4.0,
                      dotWidth: 24.0,
                      dotHeight: 16.0,
                      paintStyle: PaintingStyle.stroke,
                      strokeWidth: 1.5,
                      dotColor: Colors.grey,
                      activeDotColor: defaultColor),
                ),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                      color: defaultColor, shape: BoxShape.circle),
                  child: IconButton(
                      onPressed: () {
                        if(isLast){
                          CacheHelper.putData(key: "onBoarding", value: false);
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>Loginscreen()), (route) => false,);
                        }else{
                          pageController.nextPage(
                              duration: Duration(milliseconds: 500),
                              curve: Curves.fastEaseInToSlowEaseOut);
                        }
                      },
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                      )),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildOnBoardingItem(
    {required String imageUrl,
    required String title,
    required String description,
    context}) {
  return Column(
    children: [
      Expanded(child: Image(image: AssetImage("${imageUrl}"))),
      SizedBox(
        height: 20,
      ),
      Text(
        "${title}",
        style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.red),
      ),
      SizedBox(
        height: 20,
      ),
      Text(
        maxLines: 3,
        "${description}",
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    ],
  );
}
