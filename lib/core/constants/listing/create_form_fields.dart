final createFormFields = {
  "cars": {
    "sub": [
      {
        "id": "car",
        "name": "Car",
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
      {"id": "spare_parts", "name": "Spare Parts", "fields": genericFields},
    ],
  },

  "two_wheelers": {
    "sub": [
      {
        "id": "bikes",
        "name": "Bikes",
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
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
          {"id": "model", "name": "Model", "type": "dropdown"},
          {"id": "year", "name": "Year", "type": "dropdown"},
          {"id": "fuel", "name": "Fuel Type", "type": "dropdown"},
          {"id": "kms", "name": "Kilometers Driven", "type": "number"},
        ],
      },
      {"id": "bicycles", "name": "Bicycles", "fields": genericFields},
      {"id": "spare_parts", "name": "Spare Parts", "fields": genericFields},
    ],
  },

  "mobiles": {
    "sub": [
      {
        "id": "mobiles",
        "name": "Mobiles",
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "tablets",
        "name": "Tablets",
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {"id": "accessories", "name": "Accessories", "fields": genericFields},
    ],
  },

  "laptops": {
    "sub": [
      {
        "id": "laptops",
        "name": "Laptops",
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "desktops",
        "name": "Desktops",
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {"id": "accessories", "name": "Accessories", "fields": genericFields},
    ],
  },

  "cameras": {
    "sub": [
      {
        "id": "digital_camera",
        "name": "Digital Camera",
        "fields": [
          ...genericFields,
          {"id": "brand", "name": "Brand", "type": "dropdown"},
        ],
      },
      {
        "id": "action_cctv_camera",
        "name": "Action/CCTV Camera",
        "fields": genericFields,
      },
      {"id": "accessories", "name": "Accessories", "fields": genericFields},
    ],
  },

  "properties": {
    "sub": [
      {
        "id": "houses",
        "name": "Houses",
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
        "fields": [
          ...genericFields,
          {"id": "purpose", "name": "Type", "type": "dropdown"},
          {"id": "cent", "name": "Area (Cents)", "type": "number"},
        ],
      },
      {
        "id": "shops_offices",
        "name": "Shops & Offices",
        "fields": [
          ...genericFields,
          {"id": "purpose", "name": "Type", "type": "dropdown"},
          {"id": "sqft", "name": "Area (sqft)", "type": "number"},
        ],
      },
      {
        "id": "pg_guest_house",
        "name": "PG & Guest House",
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
        "fields": [
          ...genericFields,
          {"id": "size", "name": "Size", "type": "dropdown"},
        ],
      },
      {
        "id": "women",
        "name": "Women",
        "fields": [
          ...genericFields,
          {"id": "size", "name": "Size", "type": "dropdown"},
        ],
      },
      {"id": "kids", "name": "Kids", "fields": genericFields},
      {"id": "unisex", "name": "Unisex", "fields": genericFields},
    ],
  },
};
const genericFields = [
  {"id": "title", "name": "Title", "type": "text"},
  {"id": "description", "name": "Description", "type": "textarea"},
  {"id": "price", "name": "Price", "type": "number"},
];
