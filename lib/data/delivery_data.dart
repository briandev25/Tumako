List<Map<String, dynamic>> delivery = [
  {
    "query": "phase",
    "hint": "Select construction phase",
    "choices": [
      "Foundation",
      "Walling",
      "Finishing",
      "Roofing",
      "Plumbing",
      "Electrical",
      "Landscaping",
    ],
  },
  {
    "query": "Material Type",
    "hint": "Select material type",
    "choices": [
      "Cement",
      "Sand",
      "Ballast",
      "Steel",
      "Bricks",
      "Timber",
      "Tiles",
      "Equipments",
      "Other",
    ],
  },
  {
    "query": "Quantity Type",
    "hint": "Select quantity type",
    "choices": ["Per bag", "Per Tonne", "Per Trackload", "Per piece"],
  },
  {
    "query": "Vehicle Type",
    "hint": "Select vehicle type",
    "choices": ["PickUp", "Lorry", "Crane Truck", "Tipper"],
  },
];
