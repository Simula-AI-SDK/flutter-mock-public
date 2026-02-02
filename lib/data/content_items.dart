class ContentItem {
  final String id;
  final String title;
  final String? subtitle;
  final String imageUrl;
  final String? category;
  final int? views;

  ContentItem({
    required this.id,
    required this.title,
    this.subtitle,
    required this.imageUrl,
    this.category,
    this.views,
  });
}

final List<ContentItem> contentItems = [
  ContentItem(
    id: '1',
    title: 'Suga',
    imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=600&fit=crop',
    views: 12500,
  ),
  ContentItem(
    id: '2',
    title: 'F1 Rp',
    subtitle: 'Racing Experience',
    imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=600&fit=crop',
    views: 8900,
  ),
  ContentItem(
    id: '3',
    title: 'Mystic Forest',
    subtitle: 'Adventure Awaits',
    imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400&h=600&fit=crop',
    views: 15200,
  ),
  ContentItem(
    id: '4',
    title: 'Ford (Water Prince)',
    subtitle: 'Epic Character',
    imageUrl: 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=400&h=600&fit=crop',
    views: 21000,
  ),
  ContentItem(
    id: '5',
    title: 'Dragon Realm',
    subtitle: 'Fantasy World',
    imageUrl: 'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=400&h=600&fit=crop',
    views: 9800,
  ),
  ContentItem(
    id: '6',
    title: 'Cyber City',
    subtitle: 'Futuristic',
    imageUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=600&fit=crop',
    views: 13400,
  ),
  ContentItem(
    id: '7',
    title: 'Ocean Depths',
    subtitle: 'Underwater',
    imageUrl: 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=400&h=600&fit=crop',
    views: 11200,
  ),
  ContentItem(
    id: '8',
    title: 'Mountain Peak',
    subtitle: 'Nature',
    imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&h=600&fit=crop',
    views: 16700,
  ),
  ContentItem(
    id: '9',
    title: 'Desert Storm',
    subtitle: 'Adventure',
    imageUrl: 'https://images.unsplash.com/photo-1509316785289-025f5b846b35?w=400&h=600&fit=crop',
    views: 14300,
  ),
  ContentItem(
    id: '10',
    title: 'Space Explorer',
    subtitle: 'Sci-Fi',
    imageUrl: 'https://images.unsplash.com/photo-1446776653964-20c1d3a81b06?w=400&h=600&fit=crop',
    views: 18900,
  ),
  ContentItem(
    id: '11',
    title: 'Neon Nights',
    subtitle: 'Urban',
    imageUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=400&h=600&fit=crop',
    views: 15600,
  ),
  ContentItem(
    id: '12',
    title: 'Tropical Paradise',
    subtitle: 'Beach',
    imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400&h=600&fit=crop',
    views: 20100,
  ),
  ContentItem(
    id: '13',
    title: 'Arctic Expedition',
    subtitle: 'Cold',
    imageUrl: 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=400&h=600&fit=crop',
    views: 12800,
  ),
  ContentItem(
    id: '14',
    title: 'Jungle Adventure',
    subtitle: 'Wild',
    imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=400&h=600&fit=crop',
    views: 17500,
  ),
  ContentItem(
    id: '15',
    title: 'Sky High',
    subtitle: 'Aerial',
    imageUrl: 'https://images.unsplash.com/photo-1501594907352-04cda38ebc29?w=400&h=600&fit=crop',
    views: 16200,
  ),
  ContentItem(
    id: '16',
    title: 'Crystal Caves',
    subtitle: 'Mystical',
    imageUrl: 'https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=400&h=600&fit=crop',
    views: 19400,
  ),
  ContentItem(
    id: '17',
    title: 'Sunset Valley',
    subtitle: 'Serene',
    imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400&h=600&fit=crop',
    views: 13800,
  ),
];
