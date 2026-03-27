class Slide {
  final String title;
  final String description;
  final String image;

  Slide({required this.title, required this.description, required this.image});
}

List<Slide> travelSlides = [
  Slide(
    title: "Best Digital Partners",
    description: "We provide the best digital services for your business growth and success.",
    image: "assets/animal1.png",
  ),
  Slide(
    title: "Smart Booking System",
    description: "Book your favorite services and products with just one click easily.",
    image: "assets/animal2.png",
  ),
  Slide(
    title: "Safe and Secure",
    description: "Your data and privacy are our top priority. Travel with peace of mind.",
    image: "assets/animal3.png",
  ),
];