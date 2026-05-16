import '../models/place.dart';

final mockPlaces = [
  Place(
    id: 'p1',
    name: '檜意森活村',
    category: '景點',
    description: '嘉義市知名日式木造建築聚落，適合拍照、散步與文化探索。',
    imageUrl: 'https://picsum.photos/600/400?1',
    openTime: '09:00 - 18:00',
    rating: 4.6,
    lat: 23.4860,
    lng: 120.4535,
    tags: ['文化', '拍照', '親子'],
  ),
  Place(
    id: 'p2',
    name: '阿里山森林鐵路車庫園區',
    category: '景點',
    description: '展示森林鐵路文化與火車車庫，是嘉義代表性景點之一。',
    imageUrl: 'https://picsum.photos/600/400?2',
    openTime: '08:00 - 17:00',
    rating: 4.5,
    lat: 23.4885,
    lng: 120.4542,
    tags: ['鐵道', '文化'],
  ),
  Place(
    id: 'f1',
    name: '民主火雞肉飯',
    category: '美食',
    description: '嘉義經典火雞肉飯店家，適合作為嘉義美食第一站。',
    imageUrl: 'https://picsum.photos/600/400?3',
    openTime: '10:00 - 20:00',
    rating: 4.4,
    lat: 23.4788,
    lng: 120.4496,
    tags: ['火雞肉飯', '小吃'],
  ),
  Place(
    id: 'f2',
    name: '文化路夜市',
    category: '美食',
    description: '嘉義市區熱鬧夜市，聚集多種在地小吃與甜點。',
    imageUrl: 'https://picsum.photos/600/400?4',
    openTime: '17:00 - 23:00',
    rating: 4.3,
    lat: 23.4801,
    lng: 120.4499,
    tags: ['夜市', '小吃'],
  ),
];

final mockNews = [
  '嘉義城市觀光季開跑，推出多條特色旅遊路線',
  '文化路夜市美食地圖更新，新增人氣小吃推薦',
  '阿里山森林鐵路主題活動開放報名',
];

final mockTraffic = [
  '嘉義火車站：可轉乘公車前往市區景點',
  '市區公車：可前往檜意森活村、文化路夜市等地',
  'YouBike / UBike：適合短距離市區移動',
];