class TrendItem {
  final String imagePath;
  final String itemName;
  final String itemDescription;
  final int offerPrice;
  final int deprecatedPrice;
  final String offerPercentage;

  TrendItem({
    required this.imagePath,
    required this.itemName,
    required this.itemDescription,
    required this.offerPrice,
    required this.deprecatedPrice,
    required this.offerPercentage,
  });
}

List<TrendItem> trenItemList = [
  TrendItem(
      imagePath: 'lib/images/watch.png',
      itemName: 'IWC Schaffhausen',
      itemDescription: '2021 Pilot\'s Watch "SIHH 2019" 44mm',
      offerPrice: 650,
      deprecatedPrice: 1599,
      offerPercentage: '60% off'),
  TrendItem(
      imagePath: 'lib/images/whiteshoe.png',
      itemName: 'Labbin White Sneakers',
      itemDescription: 'For Men and Female',
      offerPrice: 650,
      deprecatedPrice: 1250,
      offerPercentage: '70% off'),
  TrendItem(
      imagePath: 'lib/images/watch.png',
      itemName: 'IWC Schaffhausen',
      itemDescription: '2021 Pilot\'s Watch "SIHH 2019" 44mm',
      offerPrice: 650,
      deprecatedPrice: 1599,
      offerPercentage: '60% off'),
  TrendItem(
      imagePath: 'lib/images/whiteshoe.png',
      itemName: 'Labbin White Sneakers',
      itemDescription: 'For Men and Female',
      offerPrice: 650,
      deprecatedPrice: 1250,
      offerPercentage: '70% off'),
];
