import '../models/product.dart';

const List<Product> dummyProducts = [
  // Featured Core 4 (preserved at top for instant discovery & compatibility)
  Product(
    name: 'Galon Aqua 19L',
    image: 'assets/images/products/gallon_mineral_19l.png',
    tag: 'BEST SELLER',
    type: 'Mineral',
    liters: 19,
    price: 69000,
    description:
        'Aqua 19L natural mountain mineral water with balanced electrolytes and factory-sealed depot cap.',
  ),
  Product(
    name: 'Vit Purified 19L',
    image: 'assets/images/products/gallon_purified_19l.png',
    tag: 'ECO PACK',
    type: 'Distilled',
    liters: 19,
    price: 65000,
    description:
        'Vit 19L multi-stage purified water with a crisp, neutral finish ideal for daily home cooking and hydration.',
  ),
  Product(
    name: 'Pristine 8+ Alkaline',
    image: 'assets/images/products/gallon_alkaline_19l.png',
    tag: 'pH 8.6+',
    type: 'Alkaline',
    liters: 19,
    price: 82000,
    description:
        'Pristine 8.6+ ionized alkaline water crafted with Japanese micro-filtration for smoother daily hydration.',
  ),
  Product(
    name: 'Le Minerale Eco 15L',
    image: 'assets/images/products/gallon_eco_pet_15l.png',
    tag: 'NO DEPOSIT',
    type: 'Mountain',
    liters: 15,
    price: 58000,
    description:
        'Le Minerale 15L single-use BPA-free PET gallon with ergonomic carry handle and tamper-evident seal.',
  ),

  // 19L Refills & Mineral Gallons (10 more -> 14 total 19L)
  Product(
    name: 'Galon Aqua Refill 19L',
    image: 'assets/images/products/gallon_mineral_19l.png',
    tag: 'REFILL',
    type: 'Mineral',
    liters: 19,
    price: 23000,
    description:
        'Closed-loop 19L Aqua refill exchange. Hand over your empty sanitized Aqua gallon upon courier arrival.',
  ),
  Product(
    name: 'Vit Purified Refill 19L',
    image: 'assets/images/products/gallon_purified_19l.png',
    tag: 'REFILL',
    type: 'Distilled',
    liters: 19,
    price: 20000,
    description:
        'Affordable 19L Vit purified refill exchange for households and pantry dispensers.',
  ),
  Product(
    name: 'Pristine 8+ Refill 19L',
    image: 'assets/images/products/gallon_alkaline_19l.png',
    tag: 'REFILL',
    type: 'Alkaline',
    liters: 19,
    price: 34000,
    description:
        '19L Pristine 8+ alkaline refill swap directly from our temperature-controlled Jakarta depot.',
  ),
  Product(
    name: 'Cleo Pure Water 19L',
    image: 'assets/images/products/gallon_demineral_19l.png',
    tag: 'PURE RO',
    type: 'Demineral',
    liters: 19,
    price: 62000,
    description:
        'Cleo hyper-filtered nano-RO water (TDS < 10 ppm) in a BPA-free 19L gallon with smart grip handle.',
  ),
  Product(
    name: 'Cleo Pure Refill 19L',
    image: 'assets/images/products/gallon_demineral_19l.png',
    tag: 'REFILL',
    type: 'Demineral',
    liters: 19,
    price: 24000,
    description:
        '19L Cleo pure demineralized refill exchange for ultra-clean coffee brewing and daily drinking.',
  ),
  Product(
    name: 'Amidis Distilled 19L',
    image: 'assets/images/products/gallon_purified_19l.png',
    tag: '0 PPM TDS',
    type: 'Distilled',
    liters: 19,
    price: 64000,
    description:
        'Amidis 19L steam-distilled water boiled and condensed for maximum purity and zero mineral residue.',
  ),
  Product(
    name: 'Amidis Distilled Refill 19L',
    image: 'assets/images/products/gallon_purified_19l.png',
    tag: 'REFILL',
    type: 'Distilled',
    liters: 19,
    price: 25000,
    description:
        '19L Amidis distilled water refill swap with sterile cap protection.',
  ),
  Product(
    name: 'Club Mineral 19L',
    image: 'assets/images/products/gallon_mineral_19l.png',
    tag: 'VALUE',
    type: 'Mineral',
    liters: 19,
    price: 56000,
    description:
        'Club 19L mountain spring mineral water sealed at the source for everyday family refreshment.',
  ),
  Product(
    name: 'Club Mineral Refill 19L',
    image: 'assets/images/products/gallon_mineral_19l.png',
    tag: 'REFILL',
    type: 'Mineral',
    liters: 19,
    price: 19000,
    description:
        'Budget-friendly 19L Club mineral water refill exchange with express 45-minute delivery.',
  ),
  Product(
    name: 'Crystalline Oxygen 19L',
    image: 'assets/images/products/gallon_oxygen_19l.png',
    tag: 'OXYGEN+',
    type: 'Oxygenated',
    liters: 19,
    price: 72000,
    description:
        'Crystalline high-oxygen mountain water infused for crisp post-workout hydration.',
  ),
  Product(
    name: 'Crystalline Oxygen Refill 19L',
    image: 'assets/images/products/gallon_oxygen_19l.png',
    tag: 'REFILL',
    type: 'Oxygenated',
    liters: 19,
    price: 26000,
    description:
        '19L Crystalline oxygenated water refill swap with sanitized depot handling.',
  ),
  Product(
    name: 'Nestlé Pure Life 19L',
    image: 'assets/images/products/gallon_mineral_19l.png',
    tag: 'CERTIFIED',
    type: 'Mineral',
    liters: 19,
    price: 68000,
    description:
        'Nestlé Pure Life 19L multi-step purified mineral water tested across 12 quality checkpoints.',
  ),
  Product(
    name: 'Flowin Signature Spring 19L',
    image: 'assets/images/products/gallon_mineral_19l.png',
    tag: 'SIGNATURE',
    type: 'Mineral',
    liters: 19,
    price: 74000,
    description:
        'Flowin house-curated volcanic spring 19L gallon with balanced pH 7.8 and silky mouthfeel.',
  ),
  Product(
    name: 'Flowin Alkaline Pro 19L',
    image: 'assets/images/products/gallon_alkaline_19l.png',
    tag: 'pH 9.0',
    type: 'Alkaline',
    liters: 19,
    price: 86000,
    description:
        'Flowin high-alkaline pH 9.0 ionized 19L gallon formulated for active wellness routines.',
  ),

  // Eco 15L & 10L Single-Use PET Gallons (8 items)
  Product(
    name: 'Le Minerale Eco 15L Twin',
    image: 'assets/images/products/gallon_eco_pet_15l.png',
    tag: '2 PACK',
    type: 'Mountain',
    liters: 15,
    price: 112000,
    description:
        'Twin pack of Le Minerale 15L recyclable PET gallons—zero bottle deposit required.',
  ),
  Product(
    name: 'Cleo Eco PET 15L',
    image: 'assets/images/products/gallon_eco_pet_15l.png',
    tag: 'ECO PACK',
    type: 'Demineral',
    liters: 15,
    price: 54000,
    description:
        'Cleo 15L lightweight single-use PET gallon with integrated ergonomic handle.',
  ),
  Product(
    name: 'Aqua Life PET 15L',
    image: 'assets/images/products/gallon_eco_pet_15l.png',
    tag: 'NEW',
    type: 'Mineral',
    liters: 15,
    price: 61000,
    description:
        'Aqua 15L 100% recyclable PET gallon engineered for apartment convenience without empty-bottle storage.',
  ),
  Product(
    name: 'Pristine Eco Alkaline 15L',
    image: 'assets/images/products/gallon_eco_pet_15l.png',
    tag: 'pH 8.6+',
    type: 'Alkaline',
    liters: 15,
    price: 69000,
    description:
        'Pristine 8+ alkaline water in a sealed 15L disposable PET jug for effortless pantry rotation.',
  ),
  Product(
    name: 'Vit Eco Spring 15L',
    image: 'assets/images/products/gallon_eco_pet_15l.png',
    tag: 'VALUE',
    type: 'Distilled',
    liters: 15,
    price: 49000,
    description:
        'Vit 15L single-use purified gallon with easy-pour shoulder and sealed hygiene cap.',
  ),
  Product(
    name: 'Flowin Eco Mountain 15L',
    image: 'assets/images/products/gallon_eco_pet_15l.png',
    tag: 'ECO',
    type: 'Mountain',
    liters: 15,
    price: 55000,
    description:
        'Flowin 15L recyclable mountain spring gallon—light enough to lift onto top-loading dispensers.',
  ),
  Product(
    name: 'Eternal Plus Alkaline 15L',
    image: 'assets/images/products/gallon_alkaline_19l.png',
    tag: 'ALKA+',
    type: 'Alkaline',
    liters: 15,
    price: 76000,
    description:
        'Eternal Plus 15L natural alkaline water rich in trace volcanic minerals.',
  ),

  // Family 5L–6L & Baby Sterile Jugs (6 items)
  Product(
    name: 'Le Minerale Family 5L',
    image: 'assets/images/products/jug_family_6l.png',
    tag: 'COMPACT',
    type: 'Mountain',
    liters: 5,
    price: 24000,
    description:
        'Portable 5L Le Minerale jug with red carry grip—ideal for kitchen counters and weekend trips.',
  ),
  Product(
    name: 'Cleo Family Handle 6L',
    image: 'assets/images/products/jug_family_6l.png',
    tag: '6L JUG',
    type: 'Demineral',
    liters: 6,
    price: 26000,
    description:
        'Cleo 6L pure water jug designed for easy refrigerator storage and kettle brewing.',
  ),
  Product(
    name: 'Aqua Family Jug 6L',
    image: 'assets/images/products/jug_family_6l.png',
    tag: 'POPULAR',
    type: 'Mineral',
    liters: 6,
    price: 28000,
    description:
        'Aqua 6L mineral water jug sealed for compact apartments, studio rooms, and picnics.',
  ),
  Product(
    name: 'Amidis Baby Sterile 5L',
    image: 'assets/images/products/jug_baby_sterile_5l.png',
    tag: 'BABY SAFE',
    type: 'Distilled',
    liters: 5,
    price: 32000,
    description:
        'Amidis ultra-pure distilled 5L jug with 0 ppm mineral load, gentle for infant formula preparation.',
  ),
  Product(
    name: 'Flowin Baby Pure 5L',
    image: 'assets/images/products/jug_baby_sterile_5l.png',
    tag: 'STERILE',
    type: 'Demineral',
    liters: 5,
    price: 34000,
    description:
        'Sterilized low-mineral 5L nursery water with tamper-evident baby-safe seal.',
  ),
  Product(
    name: 'Pristine Family Jug 6L',
    image: 'assets/images/products/jug_family_6l.png',
    tag: 'pH 8.6+',
    type: 'Alkaline',
    liters: 6,
    price: 35000,
    description:
        'Pristine 8+ alkaline water in a convenient 6L handle jug for daily desk hydration.',
  ),

  // Bottle Cases & Event Cups (12 items)
  Product(
    name: 'Aqua 600ml Case (24x)',
    image: 'assets/images/products/case_bottle_600ml.png',
    tag: 'CASE 24',
    type: 'Bottle Case',
    liters: 14,
    price: 68000,
    description:
        'Full carton of 24 × 600ml Aqua mineral bottles for family stock, meetings, and guests.',
  ),
  Product(
    name: 'Le Minerale 600ml Case (24x)',
    image: 'assets/images/products/case_bottle_600ml.png',
    tag: 'CASE 24',
    type: 'Bottle Case',
    liters: 14,
    price: 64000,
    description:
        'Carton of 24 × 600ml Le Minerale sealed bottles with naturally sweet mineral taste.',
  ),
  Product(
    name: 'Vit 600ml Case (24x)',
    image: 'assets/images/products/case_bottle_600ml.png',
    tag: 'VALUE',
    type: 'Bottle Case',
    liters: 14,
    price: 52000,
    description:
        'Economical 24 × 600ml Vit purified water carton for events and office pantries.',
  ),
  Product(
    name: 'Pristine 600ml Case (24x)',
    image: 'assets/images/products/case_bottle_600ml.png',
    tag: 'ALKALINE',
    type: 'Bottle Case',
    liters: 14,
    price: 118000,
    description:
        '24 × 600ml Pristine 8+ alkaline bottles ready for grab-and-go wellness.',
  ),
  Product(
    name: 'Aqua Mini 330ml Case (24x)',
    image: 'assets/images/products/case_bottle_330ml.png',
    tag: 'MINI 330ML',
    type: 'Bottle Case',
    liters: 8,
    price: 54000,
    description:
        '24 × 330ml compact Aqua bottles tailored for conference rooms and kids lunchboxes.',
  ),
  Product(
    name: 'Cleo Mini 330ml Case (24x)',
    image: 'assets/images/products/case_bottle_330ml.png',
    tag: 'MINI 330ML',
    type: 'Bottle Case',
    liters: 8,
    price: 49000,
    description:
        '24 × 330ml Cleo oxygen-pure mini bottles with zero-waste serving size.',
  ),
  Product(
    name: 'Nestlé Pure 330ml Case (24x)',
    image: 'assets/images/products/case_bottle_330ml.png',
    tag: 'MINI 330ML',
    type: 'Bottle Case',
    liters: 8,
    price: 53000,
    description:
        '24 × 330ml Nestlé Pure Life mini bottles for hospitality and travel.',
  ),
  Product(
    name: 'Aqua Large 1500ml Case (12x)',
    image: 'assets/images/products/case_bottle_1500ml.png',
    tag: 'CASE 12',
    type: 'Bottle Case',
    liters: 18,
    price: 76000,
    description:
        '12 × 1.5L large Aqua bottles ideal for sports teams and outdoor gatherings.',
  ),
  Product(
    name: 'Le Minerale 1500ml Case (12x)',
    image: 'assets/images/products/case_bottle_1500ml.png',
    tag: 'CASE 12',
    type: 'Bottle Case',
    liters: 18,
    price: 72000,
    description:
        '12 × 1.5L Le Minerale tall bottles with crisp mountain mineral profile.',
  ),
  Product(
    name: 'Club 1500ml Case (12x)',
    image: 'assets/images/products/case_bottle_1500ml.png',
    tag: 'SAVINGS',
    type: 'Bottle Case',
    liters: 18,
    price: 58000,
    description:
        '12 × 1.5L Club mineral water bottles at a family-friendly bulk price.',
  ),
  Product(
    name: 'Aqua Cup 220ml Box (48x)',
    image: 'assets/images/products/case_cup_220ml.png',
    tag: 'EVENT 48X',
    type: 'Bottle Case',
    liters: 11,
    price: 38000,
    description:
        'Box of 48 × 220ml sealed Aqua mineral cups with straws for gatherings and seminars.',
  ),
  Product(
    name: 'Club Cup 220ml Box (48x)',
    image: 'assets/images/products/case_cup_220ml.png',
    tag: 'EVENT 48X',
    type: 'Bottle Case',
    liters: 11,
    price: 32000,
    description:
        'Box of 48 × 220ml Club sealed cups for community events and catering.',
  ),

  // Artesian & Sparkling Glass Packs (4 items)
  Product(
    name: 'Equil Sparkling Glass (6x 380ml)',
    image: 'assets/images/products/pack_sparkling_glass.png',
    tag: 'SPARKLING',
    type: 'Sparkling',
    liters: 2,
    price: 115000,
    description:
        'Six 380ml Equil naturally sparkling artesian glass bottles for fine dining and hospitality.',
  ),
  Product(
    name: 'Equil Natural Still Glass (6x 380ml)',
    image: 'assets/images/products/pack_sparkling_glass.png',
    tag: 'GLASS',
    type: 'Mineral',
    liters: 2,
    price: 108000,
    description:
        'Six 380ml Equil natural still mountain glass bottles bottled at the volcanic source.',
  ),
  Product(
    name: 'Flowin Artesian Sparkling (6x 500ml)',
    image: 'assets/images/products/pack_sparkling_glass.png',
    tag: 'SPARKLING',
    type: 'Sparkling',
    liters: 3,
    price: 128000,
    description:
        'Fine-bubble carbonated artesian water in reusable UV-protected glass bottles.',
  ),
  Product(
    name: 'Eternal Plus Glass Pack (6x 500ml)',
    image: 'assets/images/products/pack_sparkling_glass.png',
    tag: 'pH 8.0+',
    type: 'Alkaline',
    liters: 3,
    price: 122000,
    description:
        'Six 500ml alkaline glass bottles crafted for boardrooms and wellness lounges.',
  ),

  // Multi-Gallon Value Bundles & Starter Kits (8 items)
  Product(
    name: 'Aqua 2x 19L Refill Bundle',
    image: 'assets/images/products/bundle_multi_gallon.png',
    tag: 'SAVE 10%',
    type: 'Bundle',
    liters: 38,
    price: 42000,
    description:
        'Two 19L Aqua refill swaps delivered in one trip with discounted courier fee.',
  ),
  Product(
    name: 'Aqua 3x 19L Home Bundle',
    image: 'assets/images/products/bundle_multi_gallon.png',
    tag: 'SAVE 15%',
    type: 'Bundle',
    liters: 57,
    price: 61000,
    description:
        'Three 19L Aqua refill swaps ideal for medium households staying stocked all week.',
  ),
  Product(
    name: 'Vit 3x 19L Pantry Bundle',
    image: 'assets/images/products/bundle_multi_gallon.png',
    tag: 'OFFICE',
    type: 'Bundle',
    liters: 57,
    price: 54000,
    description:
        'Three 19L Vit purified refill swaps tailored for studios and co-working pantries.',
  ),
  Product(
    name: 'Pristine 2x Alkaline 19L Bundle',
    image: 'assets/images/products/bundle_multi_gallon.png',
    tag: 'WELLNESS',
    type: 'Bundle',
    liters: 38,
    price: 64000,
    description:
        'Twin 19L Pristine 8+ alkaline refill bundle for fitness-focused households.',
  ),
  Product(
    name: 'Flowin 19L + USB Electric Pump',
    image: 'assets/images/products/bundle_starter_pump.png',
    tag: 'STARTER KIT',
    type: 'Bundle',
    liters: 19,
    price: 149000,
    description:
        'Complete first-time starter kit: 1x full 19L Flowin gallon + rechargeable USB-C automatic dispenser pump.',
  ),
  Product(
    name: 'Aqua 19L + USB Electric Pump',
    image: 'assets/images/products/bundle_starter_pump.png',
    tag: 'STARTER KIT',
    type: 'Bundle',
    liters: 19,
    price: 158000,
    description:
        'New Aqua 19L mineral gallon paired with a quiet stainless-spout USB electric dispenser pump.',
  ),
  Product(
    name: 'Office Hydration 4x 19L + Case',
    image: 'assets/images/products/bundle_multi_gallon.png',
    tag: 'BULK PRO',
    type: 'Bundle',
    liters: 76,
    price: 195000,
    description:
        'Four 19L mineral gallons plus 1 carton of 24 × 600ml guest bottles for offices.',
  ),
  Product(
    name: 'Executive Starter 2x 19L + Pump',
    image: 'assets/images/products/bundle_starter_pump.png',
    tag: 'BEST VALUE',
    type: 'Bundle',
    liters: 38,
    price: 215000,
    description:
        'Two full 19L Flowin Signature gallons with an instant-pour USB-C pump and priority courier drop.',
  ),
];
