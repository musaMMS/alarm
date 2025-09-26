
class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

final List<OnboardingModel> onboardingData = [
  OnboardingModel(
    image: "assets/morninggif1 1.png",
    title: "Discover the world, one journey at a time.",
    description:
    "From hidden gems to iconic destinations, we make travel simple, inspiring, and unforgettable. Start your next adventure today.",
  ),
  OnboardingModel(
    image: "assets/morning walk gif 1.png",
    title: "Explore new horizons, one step at a time.",
    description:
    "Every trip holds a story waiting to be lived. Let us guide you to experiences that inspire, connect, and last a lifetime.",
  ),
  OnboardingModel(
    image: "assets/Mask group.png",
    title: "See the beauty, one journey at a time.",
    description:
    "Travel made simple and exciting—discover places you’ll love and moments you’ll never forget.",
  ),
];
