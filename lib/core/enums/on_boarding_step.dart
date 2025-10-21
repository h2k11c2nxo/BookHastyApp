enum OnBoardingStep {
  step1(
    title: 'Now reading books will be easier',
    description:
        ' Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.',
    bgImagePath: 'assets/images/img_on_boarding_1.png',
    titleButton: 'Continue',
  ),
  step2(
    title: 'Your Bookish Soulmate Awaits',
    description:
        'Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.',
    bgImagePath: 'assets/images/img_on_boarding_2.png',
    titleButton: 'Get Started',
  ),
  step3(
    title: 'Start Your Adventure',
    description: 'Ready to embark on a quest for inspiration and knowledge? Your adventure begins now.',
    bgImagePath: 'assets/images/img_on_boarding_3.png',
    titleButton: 'Get Started',
  );

  final String title;
  final String description;
  final String bgImagePath;
  final String titleButton;

  const OnBoardingStep({
    required this.title,
    required this.description,
    required this.bgImagePath,
    required this.titleButton,
  });
}
