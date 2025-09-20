class AppStrings {
  final String locale;

  AppStrings(this.locale);

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // 🌍 General
      "english": "English",
      "shona": "Shona",
      "ecoBlancTitle": "ECO BLANC",
      "ecoBlanc": "Eco Blanc",
      "defaultUser": "User",
      "company": "Company",

      // 🏠 Bottom Navigation
      "home": "Home",
      "ai": "AI",
      "games": "Games",
      "weather": "Weather",
      "account": "Account",
      "marketplace": "Marketplace",
      "map": "Map",
      "policies": "Policies",

      // 🎠 Carousel Facts
      "carouselFact1": "🌱 Planting trees helps fight climate change!",
      "carouselFact2": "♻️ Recycling reduces waste and saves energy!",
      "carouselFact3": "☀️ Solar energy is clean and renewable!",
      "carouselFact4": "💧 Save water, save life!",
      "carouselFact5": "🐝 Protect pollinators—they sustain food chains!",

      // 🎮 Student Home Features
      "aiAssistant": "AI Assistant",
      "ecoGames": "Eco Games",
      "newsUpdates": "News & Updates",
      "takeAction": "Take Action",
      "community": "Community",

      // 👤 Student Account Page
      "profile": "Profile",
      "settings": "Settings",
      "privacySecurity": "Privacy & Security",
      "notifications": "Notifications",
      "signOut": "Sign Out",

      // 🏢 Corporate Home Page
      "dashboard": "Dashboard",
      "corporateMap": "Company Map",
      "corporateMarketplace": "Corporate Marketplace",
      "corporatePolicies": "Corporate Policies",
      "corporateAccount": "Corporate Account",
      "sensorData": "Sensor Data",
      "airQuality": "Air Quality",
      "co2Emission": "CO₂ Emission",
      "co2Reduction": "CO₂ Reduction Achieved",

      // 👔 Corporate Account Page
      "corporateManager": "Corporate Manager",
      "companyProfile": "Company Profile",

      // 🤖 Nova Bot Page
      "chatWithNova": "Chat with Nova",
      "askAnything": "Ask me anything...",
      "send": "Send",
      "topicSustainability":"Sustainability",
      "topicClimate":"Climate",
      "topicPollution":"Pollution",
      "topicRecycling":"Recycling",
      "topicCarbon":"Carbon",
      "topicEcosystem":"Ecosystem",
    },

    'sn': {
      // 🌍 General
      "english": "Chirungu",
      "shona": "Shona",
      "ecoBlancTitle": "ECO BLANC",
      "ecoBlanc": "Eco Blanc",
      "defaultUser": "Mushandisi",
      "company": "Kambani",

      // 🏠 Bottom Navigation
      "home": "Pamba",
      "ai": "AI",
      "games": "Mitambo",
      "weather": "Mamiro ekunze",
      "account": "Akaunzi",
      "marketplace": "Musika",
      "map": "Mepu",
      "policies": "Mitemo",

      // 🎠 Carousel Facts
      "carouselFact1": "🌱 Kudyarwa kwemiti kunobatsira kurwisa kuchinja kwemamiriro ekunze!",
      "carouselFact2": "♻️ Kushandisazve zvinhu kunoderedza marara uye kunochengetedza simba!",
      "carouselFact3": "☀️ Simba rezuva rakachena uye rinodzokororwa!",
      "carouselFact4": "💧 Chengetedza mvura, chengetedza hupenyu!",
      "carouselFact5": "🐝 Chengetedza nyuchi—ndidzo dzinochengeta chikafu!",

      // 🎮 Student Home Features
      "aiAssistant": "Mubatsiri weAI",
      "ecoGames": "Mitambo yeEco",
      "newsUpdates": "Nhau & Zvakaitika",
      "takeAction": "Tora Matanho",
      "community": "Nharaunda",

      // 👤 Student Account Page
      "profile": "Chimiro",
      "settings": "Zvirongwa",
      "privacySecurity": "Kuvanzika & Kuchengetedzwa",
      "notifications": "Zviziviso",
      "signOut": "Kubuda",

      // 🏢 Corporate Home Page
      "dashboard": "Dashboard",
      "corporateMap": "Mepu yeKambani",
      "corporateMarketplace": "Musika weMakambani",
      "corporatePolicies": "Mitemo yeKambani",
      "corporateAccount": "Akaunzi reKambani",
      "sensorData": "Dhata reMasisitimu",
      "airQuality": "Hunhu hwemhepo",
      "co2Emission": "Kubudiswa kweCO₂",
      "co2Reduction": "Kuderedzwa kweCO₂",

      // 👔 Corporate Account Page
      "corporateManager": "Maneja weKambani",
      "companyProfile": "Chimiro cheKambani",

      // 🤖 Nova Bot Page
      "chatWithNova": "Taura naNova",
      "askAnything": "Bvunza chero chinhu...",
      "send": "Tumira",
      "topicSustainability":"",
      "topicClimate":"",
      "topicPollution":"",
      "topicRecycling":"",
      "topicCarbon":"",
      "topicEcosystem":"",
    }
  };

  String getString(String key) {
    return _localizedValues[locale]?[key] ?? _localizedValues['en']![key] ?? key;
  }
}

