import '../../models/article_model.dart';

class MockData {
  MockData._();

  static const _picsum = 'https://picsum.photos/seed';

  static List<Article> articles = [
    Article(
      title: 'SpaceX Successfully Launches Starship on Historic Mars Mission',
      description:
          'SpaceX achieved a major milestone today with the successful launch of its Starship rocket on the first crewed mission to Mars, carrying six astronauts on a nine-month journey.',
      url: 'https://example.com/spacex-mars',
      imageUrl: '$_picsum/spacex/800/400',
      publishedAt: DateTime.now().subtract(const Duration(minutes: 35)).toIso8601String(),
      sourceName: 'Space News',
      content:
          'In what will be remembered as one of the greatest achievements in human history, SpaceX successfully launched its Starship rocket from Boca Chica, Texas, marking the beginning of the first crewed mission to Mars. The six-person crew, led by Commander Sarah Chen, will spend approximately nine months in transit before reaching the Red Planet. The mission aims to establish a permanent human presence on Mars.',
    ),
    Article(
      title: 'Apple Unveils Revolutionary AI-Powered Health Monitoring Device',
      description:
          'Apple announced a groundbreaking wearable health device that uses advanced AI to detect early signs of over 50 medical conditions with 99% accuracy.',
      url: 'https://example.com/apple-health',
      imageUrl: '$_picsum/apple/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
      sourceName: 'TechCrunch',
      content:
          'At its annual keynote event, Apple revealed the Apple Health Band, a wearable device capable of continuous monitoring of vital signs. Using a combination of photoplethysmography sensors and machine learning algorithms trained on millions of medical records, the device can detect early indicators of conditions ranging from diabetes to cardiac arrhythmias.',
    ),
    Article(
      title: 'Global Climate Summit Reaches Historic Agreement on Carbon Emissions',
      description:
          'World leaders at the UN Climate Summit have agreed to reduce carbon emissions by 60% by 2035, the most ambitious target ever set in international climate negotiations.',
      url: 'https://example.com/climate-summit',
      imageUrl: '$_picsum/climate/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 4)).toIso8601String(),
      sourceName: 'Reuters',
      content:
          'After two weeks of intense negotiations, delegates from 195 countries reached a landmark agreement to slash carbon emissions. The deal includes binding commitments from major economies including the US, China, and the EU, along with a \$500 billion annual fund to help developing nations transition to clean energy.',
    ),
    Article(
      title: 'Scientists Achieve Breakthrough in Quantum Computing',
      description:
          'Researchers at MIT have demonstrated a quantum computer that can solve complex problems millions of times faster than the most powerful classical supercomputers.',
      url: 'https://example.com/quantum-computing',
      imageUrl: '$_picsum/quantum/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 6)).toIso8601String(),
      sourceName: 'Nature',
      content:
          'A team of researchers at MIT has achieved what many considered impossible: a stable 1000-qubit quantum processor that maintains coherence for over 10 minutes. This breakthrough opens the door to practical quantum computing applications in drug discovery, cryptography, and climate modeling.',
    ),
    Article(
      title: 'Premier League: Manchester City Wins Dramatic Title Race',
      description:
          'Manchester City clinched the Premier League title on the final day of the season with a last-minute goal, beating Liverpool by a single point.',
      url: 'https://example.com/premier-league',
      imageUrl: '$_picsum/football/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 8)).toIso8601String(),
      sourceName: 'BBC Sport',
      content:
          'In one of the most dramatic finishes in Premier League history, Manchester City scored a 95th-minute winner to seal the title. Erling Haaland netted his 45th league goal of the season to complete a stunning comeback from 2-0 down against Aston Villa.',
    ),
    Article(
      title: 'New Study Links Mediterranean Diet to Significantly Lower Cancer Risk',
      description:
          'A comprehensive 20-year study involving 500,000 participants has found that strict adherence to the Mediterranean diet reduces overall cancer risk by 35%.',
      url: 'https://example.com/mediterranean-diet',
      imageUrl: '$_picsum/food/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 10)).toIso8601String(),
      sourceName: 'The Lancet',
      content:
          'The largest study of its kind has provided compelling evidence that a diet rich in olive oil, fish, nuts, fruits, and vegetables significantly reduces the risk of developing cancer. Researchers tracked the dietary habits and health outcomes of half a million people across 12 European countries over two decades.',
    ),
    Article(
      title: 'Electric Vehicle Sales Surpass Gasoline Cars for the First Time',
      description:
          'In a historic shift, global electric vehicle sales have overtaken traditional gasoline-powered car sales for the first time, led by strong demand in China and Europe.',
      url: 'https://example.com/ev-sales',
      imageUrl: '$_picsum/electric/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 12)).toIso8601String(),
      sourceName: 'Bloomberg',
      content:
          'The automotive industry has reached a tipping point as electric vehicle sales surpassed those of gasoline cars globally. Analysts attribute this shift to falling battery prices, expanding charging infrastructure, and increasingly strict emissions regulations across major markets.',
    ),
    Article(
      title: 'Netflix Announces Interactive AI-Generated Movie Experience',
      description:
          'Netflix unveiled a new feature that uses generative AI to create personalized movie experiences where viewers can influence the plot in real-time.',
      url: 'https://example.com/netflix-ai',
      imageUrl: '$_picsum/netflix/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 14)).toIso8601String(),
      sourceName: 'The Verge',
      content:
          'Netflix is pushing the boundaries of entertainment with its new AI Storyteller feature. Using advanced language models and real-time rendering technology, viewers can interact with characters and shape the narrative as the movie unfolds, creating a unique experience for each viewer.',
    ),
    Article(
      title: 'World\'s First 3D-Printed Organ Successfully Transplanted',
      description:
          'Surgeons at Johns Hopkins performed the first successful transplant of a fully 3D-printed kidney, marking a new era in organ transplantation.',
      url: 'https://example.com/3d-organ',
      imageUrl: '$_picsum/medical/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 18)).toIso8601String(),
      sourceName: 'New England Journal of Medicine',
      content:
          'In a procedure that could eliminate organ transplant waiting lists, surgeons at Johns Hopkins Hospital successfully transplanted a 3D-printed kidney into a 45-year-old patient. The organ was created using the patient\'s own stem cells, virtually eliminating the risk of rejection.',
    ),
    Article(
      title: 'Stock Markets Hit Record Highs Amid AI Investment Boom',
      description:
          'Global stock markets surged to all-time highs as investors poured billions into artificial intelligence companies, with the S&P 500 crossing 6,000 for the first time.',
      url: 'https://example.com/stock-markets',
      imageUrl: '$_picsum/stocks/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 20)).toIso8601String(),
      sourceName: 'Financial Times',
      content:
          'The AI investment frenzy pushed global equity markets to unprecedented levels. Technology giants like Nvidia, Microsoft, and Google parent Alphabet led the rally, with AI-focused ETFs seeing record inflows. Analysts remain divided on whether current valuations are sustainable.',
    ),
    Article(
      title: 'NASA Confirms Water Ice Deposits on Moon\'s South Pole',
      description:
          'NASA\'s latest lunar mission has confirmed vast deposits of water ice in permanently shadowed craters near the Moon\'s south pole.',
      url: 'https://example.com/nasa-moon-water',
      imageUrl: '$_picsum/moon/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 22)).toIso8601String(),
      sourceName: 'Space News',
      content:
          'NASA announced the confirmation of significant water ice reserves on the Moon, a discovery that could make sustained lunar habitation feasible. The ice, found in permanently shadowed craters, could provide drinking water, oxygen, and rocket fuel for future missions.',
    ),
    Article(
      title: 'Google DeepMind Solves New Protein Folding Challenge',
      description:
          'Google DeepMind\'s latest AI system has solved a major protein folding problem that has eluded scientists for decades.',
      url: 'https://example.com/deepmind-protein',
      imageUrl: '$_picsum/protein/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 24)).toIso8601String(),
      sourceName: 'Nature',
      content:
          'DeepMind\'s AlphaFold 3 has accurately predicted the 3D structures of protein complexes, including interactions with DNA, RNA, and small molecules. This breakthrough opens new avenues for drug discovery and understanding of diseases at a molecular level.',
    ),
    Article(
      title: 'Champions League Final: Real Madrid Edges Out Bayern Munich',
      description:
          'Real Madrid won their record-extending 16th Champions League title after a thrilling penalty shootout against Bayern Munich.',
      url: 'https://example.com/ucl-final',
      imageUrl: '$_picsum/champions/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 26)).toIso8601String(),
      sourceName: 'BBC Sport',
      content:
          'Real Madrid cemented their status as European football royalty with another Champions League triumph. After a 2-2 draw in normal time, the Spanish giants prevailed 5-4 in a dramatic penalty shootout.',
    ),
    Article(
      title: 'Amazon Unveils Drone Delivery Network Covering Major US Cities',
      description:
          'Amazon announced the expansion of its Prime Air drone delivery service to 25 major US metropolitan areas by the end of the year.',
      url: 'https://example.com/amazon-drones',
      imageUrl: '$_picsum/drone/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 28)).toIso8601String(),
      sourceName: 'Bloomberg',
      content:
          'Amazon is scaling its drone delivery ambitions with a massive expansion of the Prime Air network. The company claims deliveries of packages under 5 pounds can be completed in under 30 minutes in covered areas.',
    ),
    Article(
      title: 'Major Earthquake Strikes Western Turkey, Thousands Displaced',
      description:
          'A 7.2-magnitude earthquake struck western Turkey, causing widespread damage and displacing thousands of residents.',
      url: 'https://example.com/turkey-earthquake',
      imageUrl: '$_picsum/earthquake/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 30)).toIso8601String(),
      sourceName: 'Reuters',
      content:
          'A powerful earthquake has devastated parts of western Turkey, with rescue teams working around the clock to find survivors. International aid has begun arriving as the death toll continues to rise.',
    ),
    Article(
      title: 'Tesla Unveils Affordable Model 2 Starting at \$25,000',
      description:
          'Tesla revealed its long-awaited budget electric vehicle, the Model 2, targeting mass-market adoption with a starting price of \$25,000.',
      url: 'https://example.com/tesla-model2',
      imageUrl: '$_picsum/tesla/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 32)).toIso8601String(),
      sourceName: 'Bloomberg',
      content:
          'Tesla\'s Model 2 promises to bring electric vehicles to a broader audience. With a 300-mile range and fast-charging capability, the compact sedan could disrupt the affordable car segment.',
    ),
    Article(
      title: 'WHO Declares New Antibiotic-Resistant Superbug a Global Threat',
      description:
          'The World Health Organization has raised an alarm over a newly identified antibiotic-resistant bacteria that is spreading rapidly across hospitals.',
      url: 'https://example.com/who-superbug',
      imageUrl: '$_picsum/bacteria/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 34)).toIso8601String(),
      sourceName: 'The Lancet',
      content:
          'A new strain of antibiotic-resistant bacteria has been identified in hospitals across 30 countries. The WHO is urging governments to accelerate research into alternative treatments and to enforce stricter infection control measures.',
    ),
    Article(
      title: 'Samsung Launches Foldable Tablet with Holographic Display',
      description:
          'Samsung unveiled the Galaxy Z Tab, a foldable tablet featuring the world\'s first consumer holographic display technology.',
      url: 'https://example.com/samsung-foldable',
      imageUrl: '$_picsum/samsung/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 36)).toIso8601String(),
      sourceName: 'TechCrunch',
      content:
          'Samsung\'s Galaxy Z Tab pushes the boundaries of display technology with its tri-fold design and integrated holographic projection. The device can display 3D content without special glasses, marking a new era in portable computing.',
    ),
    Article(
      title: 'Olympic Committee Adds Esports as Official 2028 Event',
      description:
          'The International Olympic Committee voted to include competitive esports as a medal event at the 2028 Los Angeles Olympics.',
      url: 'https://example.com/olympics-esports',
      imageUrl: '$_picsum/esports/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 38)).toIso8601String(),
      sourceName: 'BBC Sport',
      content:
          'Esports will make its debut as an official Olympic event at the 2028 Los Angeles Games. The decision reflects the growing global popularity of competitive gaming and aims to attract younger audiences to the Olympics.',
    ),
    Article(
      title: 'Breakthrough: Lab-Grown Meat Receives Full FDA Approval',
      description:
          'The FDA has granted full approval for lab-grown meat products, allowing them to be sold in grocery stores across the United States.',
      url: 'https://example.com/lab-meat-fda',
      imageUrl: '$_picsum/labmeat/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 40)).toIso8601String(),
      sourceName: 'Reuters',
      content:
          'Lab-grown meat has cleared its final regulatory hurdle in the US. Several companies are preparing to launch products in major supermarket chains, promising the same taste and nutrition as conventional meat with a fraction of the environmental impact.',
    ),
    Article(
      title: 'OpenAI Releases GPT-5 with Real-Time Video Understanding',
      description:
          'OpenAI launched GPT-5, its most advanced AI model yet, capable of understanding and reasoning about live video streams in real time.',
      url: 'https://example.com/gpt5-launch',
      imageUrl: '$_picsum/openai/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 42)).toIso8601String(),
      sourceName: 'The Verge',
      content:
          'GPT-5 represents a significant leap in multimodal AI, with the ability to process and reason about video in real time. Developers can build applications that understand visual context, making AI assistants more capable than ever before.',
    ),
    Article(
      title: 'India Launches Ambitious Solar Power Satellite Project',
      description:
          'India announced a pioneering project to build a solar power satellite that will beam energy to Earth using microwave transmission.',
      url: 'https://example.com/india-solar-satellite',
      imageUrl: '$_picsum/solar/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 44)).toIso8601String(),
      sourceName: 'Nature',
      content:
          'India\'s space agency ISRO has partnered with private companies to develop a space-based solar power station. The project aims to provide clean, continuous energy by collecting solar power in orbit and transmitting it to ground stations.',
    ),
    Article(
      title: 'Uber Launches Flying Taxi Service in Dubai',
      description:
          'Uber Air officially launched its first commercial flying taxi service in Dubai, offering short urban flights for premium passengers.',
      url: 'https://example.com/uber-flying-taxi',
      imageUrl: '$_picsum/flyingtaxi/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 46)).toIso8601String(),
      sourceName: 'Bloomberg',
      content:
          'Dubai became the first city in the world to offer commercial flying taxi services through the Uber app. The electric vertical takeoff and landing (eVTOL) aircraft can transport two passengers across the city in under 15 minutes.',
    ),
    Article(
      title: 'New Gene Therapy Cures Sickle Cell Disease in Clinical Trial',
      description:
          'A groundbreaking gene therapy has cured sickle cell disease in all 50 participants of a Phase 3 clinical trial, offering hope to millions worldwide.',
      url: 'https://example.com/sickle-cell-cure',
      imageUrl: '$_picsum/genetherapy/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 48)).toIso8601String(),
      sourceName: 'New England Journal of Medicine',
      content:
          'A one-time gene therapy treatment has achieved a 100% cure rate for sickle cell disease in the largest clinical trial to date. The therapy uses CRISPR technology to correct the genetic mutation responsible for the disease.',
    ),
    Article(
      title: 'Japan\'s Bullet Train Network Breaks Speed Record at 600 km/h',
      description:
          'Japan\'s new Chuo Shinkansen maglev line set a world record by reaching 603 km/h during a test run between Tokyo and Nagoya.',
      url: 'https://example.com/japan-maglev',
      imageUrl: '$_picsum/maglev/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 50)).toIso8601String(),
      sourceName: 'Reuters',
      content:
          'Japan\'s magnetic levitation train technology continues to push the boundaries of speed. The Chuo Shinkansen, scheduled to begin commercial service in 2027, will cut travel time between Tokyo and Nagoya from 90 minutes to just 40.',
    ),
    Article(
      title: 'Spotify Introduces AI DJ That Learns Your Music Taste',
      description:
          'Spotify rolled out an AI-powered DJ feature that creates personalized playlists with spoken commentary tailored to each listener\'s taste.',
      url: 'https://example.com/spotify-ai-dj',
      imageUrl: '$_picsum/spotify/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 52)).toIso8601String(),
      sourceName: 'The Verge',
      content:
          'Spotify\'s AI DJ uses deep learning to analyze listening habits and create curated musical experiences. The feature includes a synthetic voice that introduces songs and explains why they were chosen, mimicking a real radio DJ.',
    ),
    Article(
      title: 'Australia Bans Social Media for Children Under 16',
      description:
          'Australia passed landmark legislation prohibiting children under 16 from using social media platforms, the strictest such law in the world.',
      url: 'https://example.com/australia-social-media-ban',
      imageUrl: '$_picsum/australia/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 54)).toIso8601String(),
      sourceName: 'Reuters',
      content:
          'Australia\'s new law requires social media companies to implement age-verification systems and face heavy fines for non-compliance. The bill was passed with bipartisan support citing concerns about children\'s mental health.',
    ),
    Article(
      title: 'Microsoft Acquires Game Studio Behind Viral Hit "EchoVerse"',
      description:
          'Microsoft announced the acquisition of independent game studio Luminal Games, the creators of the viral multiplayer game EchoVerse.',
      url: 'https://example.com/microsoft-luminal',
      imageUrl: '$_picsum/gaming/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 56)).toIso8601String(),
      sourceName: 'The Verge',
      content:
          'Microsoft\'s latest gaming acquisition brings the popular EchoVerse franchise under the Xbox umbrella. The deal, valued at \$4.8 billion, is Microsoft\'s largest gaming purchase since Activision Blizzard.',
    ),
    Article(
      title: 'CERN Scientists Discover New Subatomic Particle',
      description:
          'Physicists at CERN have confirmed the discovery of a previously unknown subatomic particle that could reshape our understanding of fundamental physics.',
      url: 'https://example.com/cern-particle',
      imageUrl: '$_picsum/cern/800/400',
      publishedAt: DateTime.now().subtract(const Duration(hours: 58)).toIso8601String(),
      sourceName: 'Nature',
      content:
          'The new particle, tentatively named Xi-prime, was detected during high-energy collisions at the Large Hadron Collider. Its properties don\'t fully match predictions from the Standard Model, suggesting new physics may be at play.',
    ),
  ];

  static final Map<String, List<Article>> _categoryArticles = {
    'technology': articles.where((a) =>
        a.sourceName == 'TechCrunch' ||
        a.sourceName == 'Nature' ||
        a.sourceName == 'The Verge' ||
        a.sourceName == 'Space News').toList(),
    'science': articles.where((a) =>
        a.sourceName == 'Nature' ||
        a.sourceName == 'The Lancet' ||
        a.sourceName == 'New England Journal of Medicine' ||
        a.sourceName == 'Space News').toList(),
    'sports': articles.where((a) => a.sourceName == 'BBC Sport').toList(),
    'health': articles.where((a) =>
        a.sourceName == 'The Lancet' ||
        a.sourceName == 'New England Journal of Medicine').toList(),
    'business': articles.where((a) =>
        a.sourceName == 'Bloomberg' ||
        a.sourceName == 'Financial Times' ||
        a.sourceName == 'Reuters').toList(),
    'entertainment': articles.where((a) =>
        a.sourceName == 'The Verge' ||
        a.sourceName == 'Netflix').toList(),
    'general': articles,
  };

  static List<Article> getByCategory(String? category) {
    if (category == null) return articles;
    return _categoryArticles[category] ?? articles;
  }

  static List<Article> search(List<Article> source, String? query) {
    if (query == null || query.isEmpty) return source;
    final q = query.toLowerCase();
    return source.where((a) =>
        a.title.toLowerCase().contains(q) ||
        a.description.toLowerCase().contains(q) ||
        a.sourceName.toLowerCase().contains(q)).toList();
  }
}
