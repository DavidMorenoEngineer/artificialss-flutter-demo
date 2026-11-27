import '../../domain/entities/product.dart';

/// The portfolio as published on artificialss.ai (home + /portfolio). Shared by
/// the portfolio data source and the lab assistant, which suggests from it.
abstract final class PortfolioCatalog {
  static Product byId(String id) => products.firstWhere((p) => p.id == id);

  static const products = <Product>[
    Product(
      id: 'lettras',
      name: 'Lettras.org',
      category: 'Education',
      status: ProductStatus.live,
      url: 'https://lettras.org',
      headline: 'Lettras — puzzles that respect every letter.',
      summary:
          'Free word-search maker and Unicode text styles in six languages that keep every native letter and accent — Ñ, Ç, ẞ. '
          'Print a PDF, PNG or SVG with the answer page: a free resource for teachers.',
      tags: ['Next.js', 'React', 'TypeScript', 'Tailwind', 'Rust', 'WebAssembly', 'Supabase', 'Vercel', 'Education', 'Free'],
      highlights: [
        'Word-search generator with your own words or a dictionary of more than two million words',
        '22 Unicode Social Media Styles that keep accents',
        'Free vocabulary sheets for teachers — no sign-up, no watermark',
        'Safe by design: ~30,000 unwanted words blocked in every direction of every grid',
        'Free developer SDK: npm, Kotlin and an MCP server that run locally with no keys',
      ],
    ),
    Product(
      id: 'papasar',
      name: 'Papasar.cr',
      category: 'Higher Education',
      status: ProductStatus.openBeta,
      url: 'https://papasar.cr',
      headline: 'Free Standardized Test and university-admission preparation for Costa Rican students.',
      summary: 'Practice platform for Costa Rican students preparing for public university entrance exams and final grades — play with friends.',
      tags: [
        'KMM',
        'Android',
        'iOS',
        'Web',
        'Next.js',
        'Supabase',
        'Compose Multiplatform',
        'Firebase',
        'Vercel',
        'Multiplayer',
        'Gamification',
      ],
      highlights: [
        'Practice modules for the MEP 9° and 11° Standardized Tests and the UCR, TEC, UNA and UTN admission tests',
        'Directory of 270+ university careers across UCR, TEC, UNA, UTN and UNED',
        'Five-year historical cutoff-score comparisons',
        'Admission calculator using each university\'s real published weighting formula',
      ],
    ),
    Product(
      id: 'antiquantum',
      name: 'Antiquantum.eco',
      category: 'Conservation',
      status: ProductStatus.alpha,
      url: 'https://antiquantum.eco',
      headline: 'Post-quantum cryptography and AI-powered field hardware for ecological data.',
      summary: 'Post-quantum cryptographic platform — entropy generation, hashing, and ESG services funding conservation in Turrialba, Costa Rica.',
      tags: ['Post-Quantum', 'Cryptography', 'ESG', '.eco', 'Astro', 'Panda CSS', 'Firebase', 'SHA-512', 'Conservation'],
      highlights: [
        'AI-powered cameras and field hardware for in-situ ecological data',
        'Banking-class post-quantum signing on every record',
        'Secure oracles bridging field sensors to on-chain registries',
        'Public, real-time token usage and corporate audit dashboard',
      ],
    ),
    Product(
      id: 'cryptoally',
      name: 'CryptoAlly.dev',
      category: 'Fintech',
      status: ProductStatus.alpha,
      url: 'https://cryptoally.dev',
      headline: 'Live, free portfolio tracking for cryptocurrency and equities.',
      summary: 'Live, free wallet, cryptocurrency and equity tracker. Multi-chain support, real-time markets, smart alerts. Currently in alpha.',
      tags: [
        'Android',
        'iOS',
        'Web',
        'Fintech',
        'Crypto',
        'KMM',
        'Kotlin',
        'Compose Multiplatform',
        'Rust',
        'Dioxus',
        'Supabase',
        'Multi-chain',
      ],
      highlights: [
        'Wallet tracking across 21 blockchains',
        '1,864 assets — crypto, stablecoins, US stocks/ETFs, commodities and 27 international stock markets',
        'Whale and insider wallet tracing with smart alerts',
        'Powered by the official, open-source CryptoAlly API — built in Rust, MIT-licensed',
        'Always free to use',
      ],
    ),
    Product(
      id: 'leyreal',
      name: 'Leyreal.com',
      category: 'Legal Tech',
      status: ProductStatus.liveBeta,
      url: 'https://leyreal.com',
      headline: 'Free AI legal review and document scanning under Costa Rican law.',
      summary: 'Free, open-access Costa Rican law platform: browse the public law database, look up norms in plain language and scan documents with AI. Live beta.',
      tags: ['Next.js', 'React', 'TypeScript', 'Tailwind', 'Neon Postgres', 'Upstash', 'Vercel', 'PDF.js', 'OCR', 'AI'],
      highlights: [
        'Document scanning: AI reviews every clause against Costa Rican law and flags risky terms',
        'Plain-language legal lookup in everyday Spanish and English',
        'Free public law database and registry of legislation, decrees and jurisprudence',
        'Multi-country by design',
      ],
    ),
    Product(
      id: 'leyreal-api',
      name: 'LeyReal API',
      category: 'Legal Tech',
      status: ProductStatus.liveBeta,
      url: 'https://leyreal.dev',
      headline: 'Structured Costa Rican legal data for developers and researchers.',
      summary:
          'The official LeyReal API: structured Costa Rican legislation — full text, relations and classification — as REST/JSON, '
          'in English, Spanish and Portuguese. Built in Rust. Live beta.',
      tags: ['Rust', 'REST API', 'Vercel', 'Neon Postgres', 'Opaque IDs', 'Multilingual'],
      highlights: [
        'Full text, relations and classification of Costa Rican legislation as REST/JSON',
        'English, Spanish and Portuguese',
        'Per-key opaque IDs (HKDF + Feistel)',
        'MIT-licensed public architecture showcase on GitHub',
      ],
    ),
    Product(
      id: 'marca',
      name: 'Marca.eco',
      category: 'Conservation',
      status: ProductStatus.comingSoon,
      url: 'https://marca.eco',
      headline: 'Open registry for protected ecological land.',
      summary: 'Eco certification platform — public registry, profiles, certificates, land records, and donor registry, with a Compose Multiplatform dashboard.',
      tags: ['Astro', 'Panda CSS', 'Firebase', 'Supabase', '.eco', 'Conservation', 'Cryptography'],
      highlights: [
        'Open, public land registry',
        'Binding, auditable conservation commitments',
        'Pollinator and biodiversity network records',
        'No account required for verification',
      ],
    ),
    Product(
      id: 'data-engineering',
      name: 'Data Engineering',
      category: 'Data',
      status: ProductStatus.available,
      headline: 'Reverse-engineering and structuring public data at scale.',
      summary:
          'We build automated pipelines that source, structure, clean, and continuously audit data from any system — including ones with no API, '
          'such as public web and government portals — to power our AI products\' grounded, citable answers.',
      tags: ['Python', 'Data Engineering', 'ETL', 'Web Crawling', 'Data Curation'],
      highlights: [
        'Reverse-engineering legacy systems',
        'Checkpointed relation-graph crawling',
        'Continuous data auditing with a standing rigor register',
        'Structured, queryable datasets',
      ],
    ),
    Product(
      id: 'linguistic-audit',
      name: 'Linguistic Audit',
      category: 'Language',
      status: ProductStatus.available,
      headline: 'Style, standards, and document modernization for companies and institutions.',
      summary:
          'Three turnkey workflows for companies and institutions: custom style & standards manuals, bulk document migration to new standards, '
          'and an inclusive-language MCP integration for Claude and Gemini.',
      tags: ['Style Manuals', 'Document Migration', 'Inclusive Language', 'MCP'],
      highlights: [
        'Inclusive-language manuals for companies',
        'Document migration to new standards — APA, ISO, brand voice',
        'Inclusive-language MCP for Claude and Gemini (in development)',
        'Bilingual delivery in English and Spanish',
      ],
    ),
  ];
}
