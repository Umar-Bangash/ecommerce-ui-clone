class TrendingProducts {
  final String imagePath;
  final String titleText;
  final String descriptionText;
  final int itemPrice;
  final int ratingPoints;

  TrendingProducts({
    required this.imagePath,
    required this.titleText,
    required this.descriptionText,
    required this.itemPrice,
    required this.ratingPoints,
  });
}

List<TrendingProducts> trendProductsModel = [
  TrendingProducts(
      imagePath: 'lib/images/hoddie.png',
      titleText: 'Black Winter...',
      descriptionText: 'Autumn And Winter Casual cotton-padded jacket...',
      itemPrice: 499,
      ratingPoints: 6890),
  TrendingProducts(
      imagePath: 'lib/images/stary.png',
      titleText: 'Mens Starry',
      descriptionText: 'Mens Starry Sky Printed Shirt 100% Cotton Fabric',
      itemPrice: 399,
      ratingPoints: 152344),
  TrendingProducts(
      imagePath: 'lib/images/blackdress.png',
      titleText: 'Black Dress',
      descriptionText: 'Solid Black Dress for Women, Sexy Chain Shorts Ladi...',
      itemPrice: 2000,
      ratingPoints: 523556),
  TrendingProducts(
      imagePath: 'lib/images/pinkcloth.png',
      titleText: 'Pink Embroide...',
      descriptionText: 'EARTHEN Rose Pink Embroidered Tiered Max...',
      itemPrice: 1900,
      ratingPoints: 45678),
  TrendingProducts(
      imagePath: 'lib/images/flaredress.png',
      titleText: 'Flare Dress',
      descriptionText:
          'Antheaa Black & Rust Orange Floral Print Tiered Midi F...',
      itemPrice: 1990,
      ratingPoints: 335570),
  TrendingProducts(
      imagePath: 'lib/images/denimdress.png',
      titleText: 'Denim Dress',
      descriptionText: 'Blue cotton denim dress Look 2 Printed cotton dr...',
      itemPrice: 999,
      ratingPoints: 27344),
  TrendingProducts(
      imagePath: 'lib/images/jordanstay.png',
      titleText: 'Jordan Stay',
      descriptionText:
          'The classic Air Jordan 12 to create a shoe that\'s fres...',
      itemPrice: 4499,
      ratingPoints: 1023556),
  TrendingProducts(
      imagePath: 'lib/images/realme7.png',
      titleText: 'Realme 7',
      descriptionText: '6 GB RAM | 64 GB ROM | Expandable Upto 256...',
      itemPrice: 3499,
      ratingPoints: 344567),
  TrendingProducts(
      imagePath: 'lib/images/sony.png',
      titleText: 'Sony PS 4',
      descriptionText: 'Sony PS4 Console, 1TB Slim with 3 Games: Gran Turis...',
      itemPrice: 1999,
      ratingPoints: 35566),
  TrendingProducts(
      imagePath: 'lib/images/blackjacket.png',
      titleText: 'Black Jacket',
      descriptionText:
          'This warm and comfortable jacket is great for learni...',
      itemPrice: 3999,
      ratingPoints: 223569),
  TrendingProducts(
      imagePath: 'lib/images/camera.png',
      titleText: 'D7200 Digital C..',
      descriptionText: 'D7200 Digital Camera (Nikon) In New Area...',
      itemPrice: 26999,
      ratingPoints: 67456),
  TrendingProducts(
      imagePath: 'lib/images/menshoe.png',
      titleText: 'Men & Boy Shoe..',
      descriptionText: 'George Walker Derby Brown Formal Shoes',
      itemPrice: 999,
      ratingPoints: 352678),
];
