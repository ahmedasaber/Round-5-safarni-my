import 'package:safarni/features/car_booking/data/models/car.dart';
import 'package:safarni/features/home/data/models/available_tours_model.dart';
import 'package:safarni/features/home/domain/entities/category_entity.dart';
import 'package:safarni/features/internal_tour/data/models/tours.dart';

import '../../features/home/data/models/category_model.dart';

// This file contains dummy data, which is used for testing and development purposes.

// 1.Dummy data for categories
final List<CategoryModel> categoriesDummyData = [
  CategoryModel(
    image: 'assets/images/flight-category.jpg',
    title: 'Flight',
    description: 'Book flights easily and find the best airfare deals.',
  ),
  CategoryModel(
    image: 'assets/images/car-category.jpg',
    title: 'Cars',
    description: 'Rent cars at affordable prices anywhere you go.',
  ),
  CategoryModel(
    image: 'assets/images/tours-category.jpg',
    title: 'Tours',
    description: 'Discover amazing tours and travel experiences.',
  ),
  CategoryModel(
    image: 'assets/images/hotel-category.jpg',
    title: 'Hotel',
    description: 'Find and book hotels with comfort and convenience.',
  ),
];

// 2.Dummy data for tours (both recommended and available)
final List<TourModel> toursDummyData = [
  // =======================
  // Recommended + Available
  // =======================

  TourModel(
    id: 1,
    categoryId: 3,
    title: 'The Pyramids',
    location: 'Giza',
    description:
    'Explore the ancient pyramids of Giza and discover Egypt’s history.',
    price: 300,
    image:
    'https://images.pexels.com/photos/71241/pexels-photo-71241.jpeg',
    views: 1400,
    isRecommended: true, // ⭐
    rating: 4.8,
  ),

  TourModel(
    id: 2,
    categoryId: 3,
    title: 'The Citadel of Salah El-Din',
    location: 'Cairo',
    description:
    'Historic citadel with panoramic views over Cairo.',
    price: 250,
    image:
    'https://images.pexels.com/photos/208701/pexels-photo-208701.jpeg',
    views: 1100,
    isRecommended: true, // ⭐
    rating: 4.6,
  ),

  TourModel(
    id: 3,
    categoryId: 3,
    title: 'Alexandria Library',
    location: 'Alexandria',
    description:
    'Visit the modern Library of Alexandria and seaside landmarks.',
    price: 220,
    image:
    'https://images.pexels.com/photos/4388167/pexels-photo-4388167.jpeg',
    views: 980,
    isRecommended: true, // ⭐
    rating: 4.5,
  ),

  // =======================
  // Available Only
  // =======================

  TourModel(
    id: 4,
    categoryId: 3,
    title: 'Full Day Tour - Fayoum',
    location: 'Fayoum',
    description:
    'Desert safari, waterfalls, and lakes in Fayoum.',
    price: 200,
    image:
    'https://images.pexels.com/photos/417074/pexels-photo-417074.jpeg',
    views: 860,
    isRecommended: false,
    rating: 4.2,
  ),

  TourModel(
    id: 5,
    categoryId: 3,
    title: 'Full Day Tour - Dahab',
    location: 'Dahab',
    description:
    'Beach vibes, snorkeling, and relaxation in Dahab.',
    price: 250,
    image:
    'https://images.pexels.com/photos/457882/pexels-photo-457882.jpeg',
    views: 1020,
    isRecommended: false,
    rating: 4.5,
  ),

  TourModel(
    id: 6,
    categoryId: 3,
    title: 'Full Day Tour - Luxor',
    location: 'Luxor',
    description:
    'Temples, Valley of the Kings, and ancient history.',
    price: 150,
    image:
    'https://images.pexels.com/photos/356966/pexels-photo-356966.jpeg',
    views: 1350,
    isRecommended: false,
    rating: 4.3,
  ),

  TourModel(
    id: 7,
    categoryId: 3,
    title: 'Aswan Nile Tour',
    location: 'Aswan',
    description:
    'Nile cruise and Nubian village experience.',
    price: 280,
    image:
    'https://images.pexels.com/photos/753626/pexels-photo-753626.jpeg',
    views: 900,
    isRecommended: false,
    rating: 4.4,
  ),

  TourModel(
    id: 8,
    categoryId: 3,
    title: 'Siwa Oasis Adventure',
    location: 'Siwa',
    description:
    'Oasis landscapes, salt lakes, and desert adventure.',
    price: 350,
    image:
    'https://images.pexels.com/photos/247431/pexels-photo-247431.jpeg',
    views: 720,
    isRecommended: false,
    rating: 4.6,
  ),
];

// 2.Dummy data for tours (both recommended and available)
final List<Tour> toursDummyData2 = [
  // =======================
  // Recommended + Available
  // =======================

  Tour(
    id: 1,
    categoryId: 3,
    title: 'The Pyramids',
    location: 'Giza',
    description:
    'Explore the ancient pyramids of Giza and discover Egypt’s history.',
    price: 300.toString(),
    image:
    'https://images.pexels.com/photos/71241/pexels-photo-71241.jpeg',
    views: 1400,
    isRecommended: true, // ⭐
    rating: 4.8,
  ),

  Tour(
    id: 2,
    categoryId: 3,
    title: 'The Citadel of Salah El-Din',
    location: 'Cairo',
    description:
    'Historic citadel with panoramic views over Cairo.',
    price: 250.toString(),
    image:
    'https://images.pexels.com/photos/208701/pexels-photo-208701.jpeg',
    views: 1100,
    isRecommended: true, // ⭐
    rating: 4.6,
  ),

  Tour(
    id: 3,
    categoryId: 3,
    title: 'Alexandria Library',
    location: 'Alexandria',
    description:
    'Visit the modern Library of Alexandria and seaside landmarks.',
    price: 220.toString(),
    image:
    'https://images.pexels.com/photos/4388167/pexels-photo-4388167.jpeg',
    views: 980,
    isRecommended: true, // ⭐
    rating: 4.5,
  ),

  // =======================
  // Available Only
  // =======================

  Tour(
    id: 4,
    categoryId: 3,
    title: 'Full Day Tour - Fayoum',
    location: 'Fayoum',
    description:
    'Desert safari, waterfalls, and lakes in Fayoum.',
    price: 200.toString(),
    image:
    'https://images.pexels.com/photos/417074/pexels-photo-417074.jpeg',
    views: 860,
    isRecommended: false,
    rating: 4.2,
  ),

  Tour(
    id: 5,
    categoryId: 3,
    title: 'Full Day Tour - Dahab',
    location: 'Dahab',
    description:
    'Beach vibes, snorkeling, and relaxation in Dahab.',
    price: 250.toString(),
    image:
    'https://images.pexels.com/photos/457882/pexels-photo-457882.jpeg',
    views: 1020,
    isRecommended: false,
    rating: 4.5,
  ),

  Tour(
    id: 6,
    categoryId: 3,
    title: 'Full Day Tour - Luxor',
    location: 'Luxor',
    description:
    'Temples, Valley of the Kings, and ancient history.',
    price: 150.toString(),
    image:
    'https://images.pexels.com/photos/356966/pexels-photo-356966.jpeg',
    views: 1350,
    isRecommended: false,
    rating: 4.3,
  ),

  Tour(
    id: 7,
    categoryId: 3,
    title: 'Aswan Nile Tour',
    location: 'Aswan',
    description:
    'Nile cruise and Nubian village experience.',
    price: 280.toString(),
    image:
    'https://images.pexels.com/photos/753626/pexels-photo-753626.jpeg',
    views: 900,
    isRecommended: false,
    rating: 4.4,
  ),

  Tour(
    id: 8,
    categoryId: 3,
    title: 'Siwa Oasis Adventure',
    location: 'Siwa',
    description:
    'Oasis landscapes, salt lakes, and desert adventure.',
    price: 350.toString(),
    image:
    'https://images.pexels.com/photos/247431/pexels-photo-247431.jpeg',
    views: 720,
    isRecommended: false,
    rating: 4.6,
  ),
];


final List<Category> dummyCategories = [
  Category(
    id: 1,
    name: 'Economy',
    description: 'Affordable and fuel efficient cars',
    imageUrl: 'https://www.topgear.com/sites/default/files/news-listicle/image/2023/09/LEAD.jpg',
    createdAt: '2024-01-01',
    updatedAt: '2024-01-01',
  ),
  Category(
    id: 2,
    name: 'SUV',
    description: 'Spacious and powerful cars',
    imageUrl: 'https://hips.hearstapps.com/hmg-prod/images/2-all-new-2022-jeep-grand-cherokee-trailhawk-4xe-1642517794.jpg',
    createdAt: '2024-01-01',
    updatedAt: '2024-01-01',
  ),
  Category(
    id: 3,
    name: 'Luxury',
    description: 'Premium comfort and performance',
    imageUrl: 'https://buycars.cy/storage/blog/best%20city%20cars/Volkswagen%20Up%21.png',
    createdAt: '2024-01-01',
    updatedAt: '2024-01-01',
  ),
];

final List<Car> dummyCars = [
  Car(
    id: 1,
    model: 'Yaris',
    brand: 'Toyota',
    dailyRate: '45',
    seats: 4,
    transmission: 'Automatic',
    fuelType: 'Petrol',
    hasAc: 1,
    categoryId: 1,
    createdAt: '2024-02-01',
    updatedAt: '2024-02-01',
    category: dummyCategories[0],
  ),
  Car(
    id: 2,
    model: 'Corolla',
    brand: 'Toyota',
    dailyRate: '60',
    seats: 5,
    transmission: 'Automatic',
    fuelType: 'Petrol',
    hasAc: 1,
    categoryId: 1,
    createdAt: '2024-02-01',
    updatedAt: '2024-02-01',
    category: dummyCategories[0],
  ),
  Car(
    id: 3,
    model: 'Civic',
    brand: 'Honda',
    dailyRate: '65',
    seats: 5,
    transmission: 'Manual',
    fuelType: 'Petrol',
    hasAc: 1,
    categoryId: 1,
    createdAt: '2024-02-01',
    updatedAt: '2024-02-01',
    category: dummyCategories[0],
  ),
  Car(
    id: 4,
    model: 'RAV4',
    brand: 'Toyota',
    dailyRate: '90',
    seats: 5,
    transmission: 'Automatic',
    fuelType: 'Hybrid',
    hasAc: 1,
    categoryId: 2,
    createdAt: '2024-02-01',
    updatedAt: '2024-02-01',
    category: dummyCategories[1],
  ),
  Car(
    id: 5,
    model: 'X5',
    brand: 'BMW',
    dailyRate: '150',
    seats: 5,
    transmission: 'Automatic',
    fuelType: 'Diesel',
    hasAc: 1,
    categoryId: 3,
    createdAt: '2024-02-01',
    updatedAt: '2024-02-01',
    category: dummyCategories[2],
  ),
  Car(
    id: 6,
    model: 'S-Class',
    brand: 'Mercedes',
    dailyRate: '220',
    seats: 5,
    transmission: 'Automatic',
    fuelType: 'Petrol',
    hasAc: 1,
    categoryId: 3,
    createdAt: '2024-02-01',
    updatedAt: '2024-02-01',
    category: dummyCategories[2],
  ),
];

