import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:recipes_app/Auth/register.dart';


class OnboardingModel{
  final String imagePath;
  final String title;
  final String subtitle;
  final String description;

  OnboardingModel({
    required this.imagePath, required this.title,
  required this.subtitle , required this.description
});
}

class OnBoardingScreens extends StatefulWidget {
  const OnBoardingScreens({super.key});

  @override
  State<OnBoardingScreens> createState() => _OnBoardingScreensState();
}

class _OnBoardingScreensState extends State<OnBoardingScreens> {

  final PageController _controller = PageController();
  int _currentPage  = 0;

  final List<OnboardingModel> onboardingItems = [
    OnboardingModel(
      imagePath: "images/first.jpg",
      title: "Welcome to MyApp",
      subtitle: "Your journey starts here",
      description: "Discover features designed to make your life easier.",
    ),
    OnboardingModel(
      imagePath: "images/second.jpg",
      title: "Stay Connected",
      subtitle: "Never miss an update",
      description: "Get instant notifications and stay up to date anytime.",
    ),
    OnboardingModel(
      imagePath: "images/third.jpg",
      title: "Achieve More",
      subtitle: "Boost your productivity",
      description: "Organize, track, and accomplish your goals efficiently.",
    ),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
           PageView.builder(
             controller: _controller,
               itemCount: onboardingItems.length,
               onPageChanged: (index){
                 setState(() {
                   _currentPage = index;
                 });
               },
               itemBuilder: (context , index){
               final screen = onboardingItems[index];
               return Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 35),
                 child: Column(
                    children: [
                      Container(
                        height: 350,width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                              image: AssetImage(screen.imagePath),fit: BoxFit.cover)
                        ),
                      ),
                      SizedBox(height: 55,),
                      Text(screen.title , textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),),
                      const SizedBox(height: 10),
                      Text(
                        screen.subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 15),
                      if (screen.description.isNotEmpty)
                        Text(
                          screen.description,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                        ),
                      if (index == onboardingItems.length - 1) ...[
                        const SizedBox(height: 40),
                        SizedBox(
                          height: 50,
                          width: 200,
                          child: MaterialButton(
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> RegisterScreen()));
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            color:  Colors.grey[800],
                            child: const Text("Get Started",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
               );
               }),
          Positioned(bottom: 20,
              right: 0,left: 0,
              child: Column(
            children: [
              SmoothPageIndicator(
                controller: _controller,
                count: onboardingItems.length,
                effect: ExpandingDotsEffect(
                    activeDotColor: Color(0xFF414141),
                    dotColor: Colors.grey,
                    dotWidth: 10, dotHeight: 10
                ),
              ),
            ],
          ))
        ],
      ),
    );
  }
}
