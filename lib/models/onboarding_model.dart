class OnboardingModel {
  final String title;
  final String desctitle;

  const OnboardingModel({required this.desctitle, required this.title});

  static const List<OnboardingModel> onboardingPages = [
    OnboardingModel(
        title: "WELCOME TO Car club!",
        desctitle: "Design your dream car with ease"),
    OnboardingModel(
        title: "BROWSE CAR MODELS",
        desctitle: "Explore a variety of car models"),
    OnboardingModel(
        title: "CUSTOMIZE AND BUY",
        desctitle: "Personalize and purchase your car"),
  ];
}
