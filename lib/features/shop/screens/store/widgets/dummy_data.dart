// import 'package:ecommerce/data/repositories/exceptions/user_model.dart';
import 'package:ecommerce/features/shop/models/banner_model.dart';
import 'package:ecommerce/features/shop/models/category_model.dart';
import 'package:ecommerce/routes/routes.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';

class TDummyData {
  // Banners
  static final List<BannerModel> banners = [
    BannerModel(imageUrl: CustomImageStrings.banner1, targetScreen: CustomRoutes.order, active: false),
    BannerModel(imageUrl: CustomImageStrings.banner2, targetScreen: CustomRoutes.cart, active: true),
    BannerModel(imageUrl: CustomImageStrings.banner3, targetScreen: CustomRoutes.favourites, active: true),
    BannerModel(imageUrl: CustomImageStrings.banner2, targetScreen: CustomRoutes.search, active: true),
    BannerModel(imageUrl: CustomImageStrings.banner3, targetScreen: CustomRoutes.settings, active: true),
    BannerModel(imageUrl: CustomImageStrings.banner1, targetScreen: CustomRoutes.userAddress, active: true),
    BannerModel(imageUrl: CustomImageStrings.banner2, targetScreen: CustomRoutes.checkout, active: false),
  ];

  /// -- User
  // static final UserModel user = UserModel(
  //   username: 'Haris Ali',
  //   email: 'harisalisafder.com',
  //   phoneNumber: '+923030258495',
  //   profilePicture: CustomImageStrings.user,
  //   addresses: [
  //     AddressModel(
  //       id: '1',
  //       name: 'Coding with T',
  //       phoneNumber: '+923178059528',
  //       street: '82356 Timmy Coves',
  //       city: 'South Liana',
  //       state: 'Maine',
  //       postalCode: '87665',
  //       country: 'USA',
  //     ),
  //     AddressModel(
  //       id: '6',
  //       name: 'John Doe',
  //       phoneNumber: '+1234567890',
  //       street: '123 Main Street',
  //       city: 'New York',
  //       state: 'New York',
  //       postalCode: '10001',
  //       country: 'United States',
  //     ),

  //     AddressModel(
  //       id: '2',
  //       name: 'Alice Smith',
  //       phoneNumber: '+9876543210',
  //       street: '456 Elm Avenue',
  //       city: 'Los Angeles',
  //       state: 'California',
  //       postalCode: '90001',
  //       country: 'United States',
  //     ),

  //     AddressModel(
  //       id: '3',
  //       name: 'Taimoor Sikander',
  //       phoneNumber: '+923178059528',
  //       street: 'Street 35',
  //       city: 'Islamabad',
  //       state: 'Federal',
  //       postalCode: '48000',
  //       country: 'Pakistan',
  //     ),

  //     AddressModel(
  //       id: '4',
  //       name: 'Maria Garcia',
  //       phoneNumber: '+5412345678',
  //       street: '789 Oak Road',
  //       city: 'Buenos Aires',
  //       state: 'Buenos Aires',
  //       postalCode: '1001',
  //       country: 'Argentina',
  //     ),

  //     AddressModel(
  //       id: '5',
  //       name: 'Liam Johnson',
  //       phoneNumber: '+447890123456',
  //       street: '10 Park Lane',
  //       city: 'London',
  //       state: 'England',
  //       postalCode: 'SW1A 1AA',
  //       country: 'United Kingdom',
  //     )
  //   ],
  //   id: '',
  // );

  // /// -- Cart
  // static final CartModel cart = CartModel(
  //   cartId: '001',
  //   items: [
  //     CartItemModel(
  //       productId: '001',
  //       variationId: '1',
  //       quantity: 1,
  //       title: products[0].title,
  //       image: products[0].thumbnail,
  //       brandName: products[0].brand!.name,
  //       price: products[0].productVariations![0].price,
  //       selectedVariation: products[0].productVariations![0].attributeValues,
  //     ),
  //     CartItemModel(
  //       productId: '002',
  //       variationId: '',
  //       quantity: 1,
  //       title: products[1].title,
  //       image: products[1].thumbnail,
  //       brandName: products[1].brand!.name,
  //       price: products[1].price,
  //       selectedVariation: products[1].productVariations != null ? products[1].productVariations![1].attributeValues : {},
  //     ),
  //   ],
  // );

  /// -- List of all Categories
  static final List<CategoryModel> categories = [
    CategoryModel(id: '1', image: CustomImageStrings.sportIcon, name: 'Sports', isFeatured: true),
    CategoryModel(id: '5', image: CustomImageStrings.furnitureIcon, name: 'Furniture', isFeatured: true),
    CategoryModel(id: '2', image: CustomImageStrings.electronicsIcon, name: 'Electronics', isFeatured: true),
    CategoryModel(id: '3', image: CustomImageStrings.clothIcon, name: 'Clothes', isFeatured: true),
    CategoryModel(id: '4', image: CustomImageStrings.animalIcon, name: 'Animals', isFeatured: true),
    CategoryModel(id: '6', image: CustomImageStrings.shoeIcon, name: 'Shoes', isFeatured: true),
    CategoryModel(id: '7', image: CustomImageStrings.cosmeticsIcon, name: 'Cosmetics', isFeatured: true),
    CategoryModel(id: '14', image: CustomImageStrings.jewellaryIcon, name: 'Jewelery', isFeatured: true),

    ///subcategories
    CategoryModel(id: '8',
        image: CustomImageStrings.sportIcon,
        name: 'Sport Shoes',
        parentId: '1',
        isFeatured: false),
    CategoryModel(id: '9',
        image: CustomImageStrings.sportIcon,
        name: 'Track suits',
        parentId: '1',
        isFeatured: false),
    CategoryModel(id: '10',
        image: CustomImageStrings.sportIcon,
        name: 'Sports Equipments',
        parentId: '1',
        isFeatured: false),
    //furniture
    CategoryModel(id: '11',
        image: CustomImageStrings.furnitureIcon,
        name: 'Bedroom furniture',
        parentId: '5',
        isFeatured: false),
    CategoryModel(id: '12',
        image: CustomImageStrings.furnitureIcon,
        name: 'Kitchen furniture',
        parentId: '5',
        isFeatured: false),
    CategoryModel(id: '13',
        image: CustomImageStrings.furnitureIcon,
        name: 'Office furniture',
        parentId: '5',
        isFeatured: false),
    //electronics
    CategoryModel(id: '14',
        image: CustomImageStrings.electronicsIcon,
        name: 'Laptop',
        parentId: '2',
        isFeatured: false),
    CategoryModel(id: '15',
        image: CustomImageStrings.electronicsIcon,
        name: 'Mobile',
        parentId: '2',
        isFeatured: false),

    CategoryModel(id: '16',
        image: CustomImageStrings.clothIcon,
        name: 'Shirts',
        parentId: '3',
        isFeatured: false),
  ];

  /// -- List of all Products
  // static final List<ProductModel> products = [
  //   ProductModel(
  //     id: '001',
  //     title: 'Green Nike sports shoe',
  //     stock: 15,
  //     price: 135,
  //     isFeatured: true,
  //     thumbnail: CustomImageStrings.productImage1,
  //     description: 'Green Nike sports shoe',
  //     brand: BrandModel(id: '1',
  //         image: CustomImageStrings.nikeLogo,
  //         name: 'Nike',
  //         productsCount: 265,
  //         isFeatured: true),
  //     images: [CustomImageStrings.productImage1, CustomImageStrings.productImage23, CustomImageStrings.productImage21, CustomImageStrings.productImage9],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '1',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Black', 'Red']),
  //       ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
  //     ],
  //     productVariations: [
  //       ProductVariationModel(
  //           id: '1',
  //           stock: 34,
  //           price: 134,
  //           salePrice: 122.6,
  //           image: CustomImageStrings.productImage1,
  //           description: 'This is a Product description for Green Nike sports shoe.',
  //           attributeValues: {'Color': 'Green', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '2',
  //           stock: 15,
  //           price: 132,
  //           image: CustomImageStrings.productImage23,
  //           attributeValues: {'Color': 'Black', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '3',
  //           stock: 0,
  //           price: 234,
  //           image: CustomImageStrings.productImage23,
  //           attributeValues: {'Color': 'Black', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '4',
  //           stock: 222,
  //           price: 232,
  //           image: CustomImageStrings.productImage1,
  //           attributeValues: {'Color': 'Green', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '5',
  //           stock: 0,
  //           price: 334,
  //           image: CustomImageStrings.productImage21,
  //           attributeValues: {'Color': 'Red', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '6',
  //           stock: 11,
  //           price: 332,
  //           image: CustomImageStrings.productImage21,
  //           attributeValues: {'Color': 'Red', 'Size': 'EU 32'}),
  //     ],
  //     productType: 'ProductType.variable',
  //   ),
  //   ProductModel(
  //     id: '002',
  //     title: 'Blue T-shirt for all ages',
  //     stock: 15,
  //     price: 35,
  //     isFeatured: true,
  //     thumbnail: CustomImageStrings.productImage69,
  //     description:
  //     'This is a Product description for Blue Nike Sleeve less vest. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '6', image: CustomImageStrings.zaraLogo, name: 'ZARA'),
  //     images: [CustomImageStrings.productImage68, CustomImageStrings.productImage69, CustomImageStrings.productImage5],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '16',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   ProductModel(
  //     id: '003',
  //     title: 'Leather brown Jacket',
  //     stock: 15,
  //     price: 38000,
  //     isFeatured: false,
  //     thumbnail: CustomImageStrings.productImage64,
  //     description:
  //     'This is a Product description for Leather brown Jacket. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '6', image: CustomImageStrings.zaraLogo, name: 'ZARA'),
  //     images: [CustomImageStrings.productImage64, CustomImageStrings.productImage65, CustomImageStrings.productImage66, CustomImageStrings.productImage67],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '16',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   ProductModel(
  //     id: '004',
  //     title: '4 Color collar t-shirt dry fit',
  //     stock: 15,
  //     price: 135,
  //     isFeatured: false,
  //     thumbnail: CustomImageStrings.productImage60,
  //     description:
  //     'This is a Product description for 4 Color collar t-shirt dry fit. There are more things that can be added but its just a demo and nothing else.',
  //     brand: BrandModel(id: '6', image: CustomImageStrings.zaraLogo, name: 'ZARA'),
  //     images: [CustomImageStrings.productImage60, CustomImageStrings.productImage61, CustomImageStrings.productImage62, CustomImageStrings.productImage63],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '16',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Color', values: ['Red', 'Yellow', 'Green', 'Blue']),
  //       ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
  //     ],
  //     productVariations: [
  //       ProductVariationModel(
  //           id: '1',
  //           stock: 34,
  //           price: 134,
  //           salePrice: 122.6,
  //           image: CustomImageStrings.productImage60,
  //           description: 'This is a Product description for 4 Color collar t-shirt dry fit',
  //           attributeValues: {'Color': 'Red', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '2',
  //           stock: 15,
  //           price: 132,
  //           image: CustomImageStrings.productImage60,
  //           attributeValues: {'Color': 'Red', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '3',
  //           stock: 0,
  //           price: 234,
  //           image: CustomImageStrings.productImage61,
  //           attributeValues: {'Color': 'Yellow', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '4',
  //           stock: 222,
  //           price: 232,
  //           image: CustomImageStrings.productImage61,
  //           attributeValues: {'Color': 'Yellow', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '5',
  //           stock: 0,
  //           price: 334,
  //           image: CustomImageStrings.productImage62,
  //           attributeValues: {'Color': 'Green', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '6',
  //           stock: 11,
  //           price: 332,
  //           image: CustomImageStrings.productImage62,
  //           attributeValues: {'Color': 'Green', 'Size': 'EU 30'}),
  //       ProductVariationModel(
  //           id: '7',
  //           stock: 0,
  //           price: 334,
  //           image: CustomImageStrings.productImage63,
  //           attributeValues: {'Color': 'Blue', 'Size': 'EU 30'}),
  //       ProductVariationModel(
  //           id: '8',
  //           stock: 11,
  //           price: 332,
  //           image: CustomImageStrings.productImage63,
  //           attributeValues: {'Color': 'Blue', 'Size': 'EU 34'}),
  //     ],
  //     productType: 'ProductType.variable',
  //   ),

  //   ///Products after banner
  //   ProductModel(
  //     id: '005',
  //     title: 'Nike Air Jordon Shoes',
  //     stock: 15,
  //     price: 35,
  //     isFeatured: false,
  //     thumbnail: CustomImageStrings.productImage10,
  //     description: 'Nike Air Jordon Shoes for running. Quality product, Long Lasting',
  //     brand: BrandModel(id: '1',
  //         image: CustomImageStrings.nikeLogo,
  //         name: 'Nike',
  //         productsCount: 265,
  //         isFeatured: true),
  //     images: [CustomImageStrings.productImage7, CustomImageStrings.productImage8, CustomImageStrings.productImage9, CustomImageStrings.productImage10],
  //     salePrice: 30,
  //     sku: 'ABR4568',
  //     categoryId: '8',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Color', values: ['Orange', 'Black', 'Brown']),
  //       ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
  //     ],
  //     productVariations: [
  //       ProductVariationModel(
  //           id: '1',
  //           stock: 16,
  //           price: 36,
  //           salePrice: 12.6,
  //           image: CustomImageStrings.productImage8,
  //           description:
  //           'Flutter is Google’s mobile UI open source framework to build high-quality native (super fast) interfaces for iOS and Android apps with the unified codebase.',
  //           attributeValues: {'Color': 'Orange', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '2',
  //           stock: 15,
  //           price: 35,
  //           image: CustomImageStrings.productImage7,
  //           attributeValues: {'Color': 'Black', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '3',
  //           stock: 14,
  //           price: 34,
  //           image: CustomImageStrings.productImage9,
  //           attributeValues: {'Color': 'Brown', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '4',
  //           stock: 13,
  //           price: 33,
  //           image: CustomImageStrings.productImage7,
  //           attributeValues: {'Color': 'Black', 'Size': 'EU 34'}),
  //       ProductVariationModel(
  //           id: '5',
  //           stock: 12,
  //           price: 32,
  //           image: CustomImageStrings.productImage9,
  //           attributeValues: {'Color': 'Brown', 'Size': 'EU 32'}),
  //       ProductVariationModel(
  //           id: '6',
  //           stock: 11,
  //           price: 31,
  //           image: CustomImageStrings.productImage8,
  //           attributeValues: {'Color': 'Orange', 'Size': 'EU 32'}),
  //     ],
  //     productType: 'ProductType.variable',
  //   ),
  //   ProductModel(
  //     id: '006',
  //     title: 'SAMSUNG Galaxy S9',
  //     stock: 15,
  //     price: 750,
  //     isFeatured: false,
  //     thumbnail: CustomImageStrings.productImage11,
  //     description: 'SAMSUNG Galaxy S9 (Pink, 64 GB)  (4 GB RAM), Long Battery timing',
  //     brand: BrandModel(id: '7', image: CustomImageStrings.appleLogo, name: 'Samsung'),
  //     images: [CustomImageStrings.productImage11, CustomImageStrings.productImage12, CustomImageStrings.productImage13, CustomImageStrings.productImage12],
  //     salePrice: 650,
  //     sku: 'ABR4568',
  //     categoryId: '2',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   ProductModel(
  //     id: '007',
  //     title: 'TOMI Dog food',
  //     stock: 15,
  //     price: 20,
  //     isFeatured: false,
  //     thumbnail: CustomImageStrings.productImage18,
  //     description:
  //     'This is a Product description for TOMI Dog food. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '7', image: CustomImageStrings.appleLogo, name: 'Tomi'),
  //     salePrice: 10,
  //     sku: 'ABR4568',
  //     categoryId: '4',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  //   //008 after 040
  //   ProductModel(
  //     id: '009',
  //     title: 'Nike Air Jordon 19 Blue',
  //     stock: 15,
  //     price: 400,
  //     isFeatured: false,
  //     thumbnail: CustomImageStrings.productImage19,
  //     description:
  //     'This is a Product description for Nike Air Jordon. There are more things that can be added but i am just practicing and nothing else.',
  //     brand: BrandModel(id: '1', image: CustomImageStrings.nikeLogo, name: 'Nike'),
  //     images: [CustomImageStrings.productImage19, CustomImageStrings.productImage20, CustomImageStrings.productImage21, CustomImageStrings.productImage22],
  //     salePrice: 200,
  //     sku: 'ABR4568',
  //     categoryId: '8',
  //     productAttributes: [
  //       ProductAttributeModel(name: 'Size', values: ['EU34', 'EU32']),
  //       ProductAttributeModel(name: 'Color', values: ['Green', 'Red', 'Blue']),
  //     ],
  //     productType: 'ProductType.single',
  //   ),
  // ];

  /// -- Sorting Filters for search
  static final sortingFilters = [
    SortFilterModel(id: '1', name: 'Name'),
    SortFilterModel(id: '2', name: 'Lowest Price'),
    SortFilterModel(id: '3', name: 'Most Popular'),
    SortFilterModel(id: '4', name: 'Highest Price'),
    SortFilterModel(id: '5', name: 'Newest'),
    SortFilterModel(id: '6', name: 'Most Suitable'),
  ];

}

class SortFilterModel {
  String id;
  String name;

  SortFilterModel({required this.id, required this.name});
}