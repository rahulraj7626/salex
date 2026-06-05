import 'package:flutter/material.dart';

final createFormFields = {
  "cars": {
    "sub": [
      {
        "id": "car",
        "name": "Car",
        "icon": Icons.directions_car_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
          {"id": "model", "name": "Model", "type": "dropdown"},
          {"id": "year", "name": "Year", "type": "dropdown"},
          {"id": "fuel", "name": "Fuel Type", "type": "dropdown"},
          {"id": "kms", "name": "Kilometers Driven", "type": "number"},
          {"id": "transmission", "name": "Transmission", "type": "dropdown"},
        ],
      },
      {
        "id": "spare_parts",
        "name": "Spare Parts",
        "icon": Icons.build_rounded,
        "fields": genericFields,
      },
    ],
  },

  "two_wheelers": {
    "sub": [
      {
        "id": "bikes",
        "name": "Bikes",
        "icon": Icons.motorcycle_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
          {"id": "model", "name": "Model", "type": "dropdown"},
          {"id": "year", "name": "Year", "type": "dropdown"},
          {"id": "fuel", "name": "Fuel Type", "type": "dropdown"},
          {"id": "kms", "name": "Kilometers Driven", "type": "number"},
        ],
      },
      {
        "id": "scooters",
        "name": "Scooters",
        "icon": Icons.moped_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
          {"id": "model", "name": "Model", "type": "dropdown"},
          {"id": "year", "name": "Year", "type": "dropdown"},
          {"id": "fuel", "name": "Fuel Type", "type": "dropdown"},
          {"id": "kms", "name": "Kilometers Driven", "type": "number"},
        ],
      },
      {
        "id": "bicycles",
        "name": "Bicycles",
        "icon": Icons.pedal_bike_rounded,
        "fields": genericFields,
      },
      {
        "id": "spare_parts",
        "name": "Spare Parts",
        "icon": Icons.build_rounded,
        "fields": genericFields,
      },
    ],
  },

  "mobiles": {
    "sub": [
      {
        "id": "mobiles",
        "name": "Mobiles",
        "icon": Icons.smartphone_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "tablets",
        "name": "Tablets",
        "icon": Icons.tablet_android_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "accessories",
        "name": "Accessories",
        "icon": Icons.headphones_rounded,
        "fields": genericFields,
      },
    ],
  },

  "laptops": {
    "sub": [
      {
        "id": "laptops",
        "name": "Laptops",
        "icon": Icons.laptop_mac_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "desktops",
        "name": "Desktops",
        "icon": Icons.desktop_windows_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "accessories",
        "name": "Accessories",
        "icon": Icons.keyboard_rounded,
        "fields": genericFields,
      },
    ],
  },

  "cameras": {
    "sub": [
      {
        "id": "digital_camera",
        "name": "Digital Camera",
        "icon": Icons.camera_alt_rounded,
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "action_cctv_camera",
        "name": "Action/CCTV Camera",
        "icon": Icons.videocam_rounded,
        "fields": genericFields,
      },
      {
        "id": "accessories",
        "name": "Accessories",
        "icon": Icons.camera_rounded,
        "fields": genericFields,
      },
    ],
  },

  "properties": {
    "sub": [
      {
        "id": "houses",
        "name": "Houses",
        "icon": Icons.home_rounded,
        "fields": [
          ...genericFields,
          {"id": "purpose", "name": "Type", "type": "dropdown"},
          {"id": "bhk", "name": "BHK", "type": "dropdown"},
          {"id": "cent", "name": "Area (Cents)", "type": "number"},
        ],
      },
      {
        "id": "lands_plots",
        "name": "Lands & Plots",
        "icon": Icons.terrain_rounded,
        "fields": [
          ...genericFields,
          {"id": "purpose", "name": "Type", "type": "dropdown"},
          {"id": "cent", "name": "Area (Cents)", "type": "number"},
        ],
      },
      {
        "id": "shops_offices",
        "name": "Shops & Offices",
        "icon": Icons.business_rounded,
        "fields": [
          ...genericFields,
          {"id": "purpose", "name": "Type", "type": "dropdown"},
          {"id": "sqft", "name": "Area (sqft)", "type": "number"},
        ],
      },
      {
        "id": "pg_guest_house",
        "name": "PG & Guest House",
        "icon": Icons.hotel_rounded,
        "fields": [
          ...genericFields,
          {"id": "meals", "name": "Meals included?", "type": "dropdown"},
        ],
      },
    ],
  },

  "fashion": {
    "sub": [
      {
        "id": "men",
        "name": "Men",
        "icon": Icons.man_rounded,
        "fields": [
          ...genericFields,
          {"id": "size", "name": "Size", "type": "dropdown"},
        ],
      },
      {
        "id": "women",
        "name": "Women",
        "icon": Icons.woman_rounded,
        "fields": [
          ...genericFields,
          {"id": "size", "name": "Size", "type": "dropdown"},
        ],
      },
      {
        "id": "kids",
        "name": "Kids",
        "icon": Icons.child_care_rounded,
        "fields": genericFields,
      },
      {
        "id": "unisex",
        "name": "Unisex",
        "icon": Icons.wc_rounded,
        "fields": genericFields,
      },
    ],
  },
};
const genericFields = [
  {"id": "title", "name": "Title", "type": "text"},
  {"id": "description", "name": "Description", "type": "textarea"},
  {"id": "price", "name": "Price", "type": "number"},
];

const categoryHints = {
  "cars": {
    "title": "Enter title (eg: Toyota Fortuner 2021)",
    "description":
        "Enter description (eg: Single owner, doctor driven, service history available)",
    "sub": {
      "car": {
        "title": "Enter car title (eg: Toyota Fortuner 2.8L 4WD 2021)",
        "description":
            "Enter car description (eg: Single owner, doctor driven, complete showroom service history)",
      },
      "spare_parts": {
        "title": "Enter spare part title (eg: Amaron Battery 35AH)",
        "description":
            "Enter description (eg: Under 2 years warranty, original bill and warranty card available)",
      },
    },
  },
  "two_wheelers": {
    "title": "Enter title (eg: Royal Enfield Classic 350)",
    "description":
        "Enter description (eg: Excellent condition, new tires, insurance valid)",
    "sub": {
      "bikes": {
        "title": "Enter bike title (eg: Yamaha R15 V4 2022)",
        "description":
            "Enter bike description (eg: Excellent mileage, Dual channel ABS, first owner, insurance valid)",
      },
      "scooters": {
        "title": "Enter scooter title (eg: Honda Activa 6G Premium)",
        "description":
            "Enter scooter description (eg: Used for daily commute, scratchless body, serviced regularly)",
      },
      "bicycles": {
        "title": "Enter bicycle title (eg: Firefox Target 21 Speed MTB)",
        "description":
            "Enter description (eg: Lightly used, Shimano gears, dual disc brakes, accessories included)",
      },
      "spare_parts": {
        "title": "Enter parts title (eg: Motul 10W40 Engine Oil 1L)",
        "description":
            "Enter description (eg: Sealed pack, genuine oil, perfect for 150cc+ bikes)",
      },
    },
  },
  "mobiles": {
    "title": "Enter title (eg: iPhone 14 Pro Max)",
    "description":
        "Enter description (eg: Scratchless condition, battery health 95%, bill & box available)",
    "sub": {
      "mobiles": {
        "title":
            "Enter mobile title (eg: iPhone 15 Pro Natural Titanium 128GB)",
        "description":
            "Enter mobile description (eg: Battery health 96%, original box and cable, always in case)",
      },
      "tablets": {
        "title": "Enter tablet title (eg: iPad Air 5th Gen M1 Wi-Fi)",
        "description":
            "Enter tablet description (eg: Under Apple warranty, screen protector applied, includes iPad case)",
      },
      "accessories": {
        "title": "Enter accessory title (eg: Apple AirPods Pro 2nd Gen)",
        "description":
            "Enter description (eg: Active noise cancellation, under 6 months old, charging case included)",
      },
    },
  },
  "laptops": {
    "title": "Enter title (eg: MacBook Pro M2)",
    "description":
        "Enter description (eg: 16GB RAM, 512GB SSD, under warranty, box included)",
    "sub": {
      "laptops": {
        "title": "Enter laptop title (eg: MacBook Air M3 13-inch 8GB/256GB)",
        "description":
            "Enter laptop description (eg: Battery cycle count 40, scratchless body, original charger and box)",
      },
      "desktops": {
        "title": "Enter desktop title (eg: Custom Gaming PC RTX 4070)",
        "description":
            "Enter desktop description (eg: Intel i7 13700K, 32GB DDR5 RAM, 1TB NVMe SSD, liquid cooled)",
      },
      "accessories": {
        "title": "Enter accessory title (eg: Logitech MX Master 3S Mouse)",
        "description":
            "Enter description (eg: Brand new condition, silent clicks, USB-C cable included, box available)",
      },
    },
  },
  "cameras": {
    "title": "Enter title (eg: Sony A7 III with 28-70mm lens)",
    "description":
        "Enter description (eg: Mint condition, shutter count 15k, bill & box available)",
    "sub": {
      "digital_camera": {
        "title": "Enter camera title (eg: Fujifilm X-T5 Mirrorless Camera)",
        "description":
            "Enter camera description (eg: Shutter count 4000, looks like new, includes battery and strap)",
      },
      "action_cctv_camera": {
        "title": "Enter camera title (eg: GoPro Hero 12 Black)",
        "description":
            "Enter description (eg: Waterproof action camera, includes chest mount, selfie stick, and extra battery)",
      },
      "accessories": {
        "title": "Enter accessory title (eg: DJI Ronin-SC 3-Axis Gimbal)",
        "description":
            "Enter description (eg: Stabilization gimbal, works perfectly, carry case and all mounts included)",
      },
    },
  },
  "properties": {
    "title": "Enter title (eg: 3 BHK Villa near Kochi Metro)",
    "description":
        "Enter description (eg: Gated community, 24/7 security, fully furnished kitchen)",
    "sub": {
      "houses": {
        "title": "Enter house title (eg: 4 BHK Luxury Villa for Sale at Aluva)",
        "description":
            "Enter house description (eg: Gated community, 4 bathrooms, modular kitchen, open well water, 2 car parking slots)",
      },
      "lands_plots": {
        "title": "Enter plot title (eg: 12 Cents Residential Land at Kakkanad)",
        "description":
            "Enter plot description (eg: Rectangular plot, lorry access, compound wall, near InfoPark, clean papers)",
      },
      "shops_offices": {
        "title":
            "Enter commercial title (eg: 1200 Sq Ft Office Space for Rent at MG Road)",
        "description":
            "Enter description (eg: Fully furnished office, 15 seats, manager cabin, conference room, AC installed)",
      },
      "pg_guest_house": {
        "title":
            "Enter PG title (eg: Luxury Men's Hostel near InfoPark Phase 1)",
        "description":
            "Enter description (eg: Single/double sharing, Wi-Fi, laundry, homely food included, no deposit)",
      },
    },
  },
  "fashion": {
    "title": "Enter title (eg: Nike Air Max Size 10 Black)",
    "description":
        "Enter description (eg: Brand new, unused, original packing, purchase bill included)",
    "sub": {
      "men": {
        "title":
            "Enter clothing/shoe title (eg: Levi's 511 Slim Fit Jeans Blue 32)",
        "description":
            "Enter clothing/shoe description (eg: Unused with tag, dark shade, premium cotton quality)",
      },
      "women": {
        "title": "Enter fashion title (eg: Zara Floral A-Line Summer Dress)",
        "description":
            "Enter description (eg: Like new, worn once, size M, soft rayon material)",
      },
      "kids": {
        "title":
            "Enter kids fashion title (eg: Adidas Kids Superstar Shoes Size 3)",
        "description":
            "Enter description (eg: Excellent condition, gently used kids shoes, durable leather, original box included)",
      },
      "unisex": {
        "title":
            "Enter unisex fashion title (eg: Ray-Ban Wayfarer Classic Sunglasses)",
        "description":
            "Enter description (eg: Polarized green lenses, black frame, standard size, carrying case included)",
      },
    },
  },
};
