import 'package:injectable/injectable.dart';

import '../../domain/entities/legal_content.dart';

/// Static, deterministic content — no backend, matching the other showcase repos.
abstract interface class LegalDataSource {
  Future<LegalContent> fetch();
}

@LazySingleton(as: LegalDataSource)
class LegalMockDataSource implements LegalDataSource {
  const LegalMockDataSource();

  @override
  Future<LegalContent> fetch() async => const LegalContent(
    title: 'Your Legal Partner in Costa Rica.',
    intro:
        'End-to-end legal advisory for individuals, investors, and businesses operating in Costa Rica. From immigration and real estate '
        'to corporate structuring and dispute resolution — a network of licensed Costa Rican attorneys guides you at every step.',
    pillars: [
      LegalPillar(title: 'Costa Rican Law', body: 'Deep expertise in local regulations, SUGEF, CCSS, and municipal norms.'),
      LegalPillar(title: 'Licensed Attorneys', body: 'Every case handled by experienced, bar-certified Costa Rican lawyers.'),
      LegalPillar(title: 'Transparent & Reliable', body: 'Clear communication, no hidden fees, and full compliance.'),
      LegalPillar(title: 'Efficient & Accessible', body: 'Streamlined processes to reduce costs for SMBs, expats, and startups.'),
    ],
    calls: [
      CallPlan(
        name: 'Quick Consultation',
        price: r'$20',
        per: '/ 30 minutes',
        body: 'A focused call to get fast clarity on a specific legal question.',
      ),
      CallPlan(
        name: 'Full Advisory Hour',
        price: r'$40',
        per: '/ 1 hour',
        body: 'In-depth guidance when your situation needs more time and detail.',
        popular: true,
      ),
      CallPlan(
        name: 'Legal Info Request',
        price: 'Free',
        per: 'email reply',
        body: 'Send us your question and get a written response from our legal team — no call required.',
      ),
    ],
    areas: [
      PracticeArea(
        title: 'Immigration & Residency',
        services: [
          'Temporary & Permanent Residency',
          'Work & Investor Visas',
          'Citizenship Applications',
          'Family Reunification',
          'Visa Renewals & Extensions',
        ],
      ),
      PracticeArea(
        title: 'Real Estate',
        services: [
          'Property Purchases & Sales',
          'Title Verification & Registry',
          'Condominium Law',
          'Zoning & Land Use Permits',
          'Foreign Ownership Compliance',
        ],
      ),
      PracticeArea(
        title: 'Corporate Setup',
        services: [
          'Business Incorporation (SA / SRL)',
          'Permits & Operating Licenses',
          'Tax & Accounting Support',
          'Corporate Governance',
          'Annual Compliance Filings',
        ],
      ),
      PracticeArea(
        title: 'Due Diligence & Verification',
        services: [
          'Title & Lien Searches',
          'Legal & Financial Investigations',
          'Investment Risk Assessment',
          'Environmental Compliance Checks',
          'Seller Background Verification',
        ],
      ),
      PracticeArea(
        title: 'Legal Representation',
        services: [
          'Contract & Notary Services',
          'Dispute Resolution & Mediation',
          'Labor Law & Employment Disputes',
          'Administrative Appeals',
        ],
      ),
      PracticeArea(
        title: 'Escrow & Transaction Support',
        services: [
          'Secure Escrow Services',
          'Funds & Transaction Management',
          'Closing Coordination',
          'Cross-Border Payment Facilitation',
        ],
      ),
    ],
    pathways: [
      ResidencyPathway(
        name: 'Pensionado',
        category: 'Cat. 01 · Temporary Residency',
        summary:
            r'For retirees with a guaranteed pension income — the most accessible category. Minimum $1,000/month certified income '
            'from a government or institutional pension.',
        processing: '10–14 months',
      ),
      ResidencyPathway(
        name: 'Rentista',
        category: 'Cat. 02 · Temporary Residency',
        summary: 'For applicants with stable passive income, such as investments or rental income, certified by a financial institution.',
        processing: '10–14 months (complex cases up to 24)',
      ),
      ResidencyPathway(
        name: 'Investor',
        category: 'Cat. 03 · Temporary Residency · Law 9996',
        summary: 'For foreigners who invest in Costa Rican real estate, businesses or productive projects under Law 9996.',
        processing: '12+ months',
      ),
      ResidencyPathway(
        name: 'Digital Nomad',
        category: 'Cat. 05 · Special Stay Category · Law 10008',
        summary: r'For remote workers employed or contracted abroad. One-time $100 fee; exempt from CCSS with international health insurance.',
        processing: '< 30 days',
      ),
      ResidencyPathway(
        name: 'Family Tie',
        category: 'Cat. 04 · Temporary / Permanent Residency',
        summary: 'For spouses, parents and children of Costa Rican citizens — with direct access to permanent residency in some cases.',
      ),
      ResidencyPathway(
        name: 'Worker',
        category: 'Cat. 06 · Temporary Residency',
        summary: 'For company staff and employees hired by a Costa Rican employer.',
      ),
    ],
    generalRequirements: [
      'Passport (apostilled)',
      'Registration form',
      'Criminal background check',
      'Fingerprints',
      'Medical certificate',
      'Consular registration',
      r'$50 application fee · $128–133 DIMEX card',
    ],
  );
}
