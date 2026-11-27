import 'package:flutter/material.dart';

import '../../academy/presentation/pages/academy_page.dart';
import '../../contact/presentation/pages/contact_page.dart';
import '../../home/presentation/pages/home_page.dart';
import '../../legal/presentation/pages/legal_page.dart';
import '../../portfolio/presentation/pages/portfolio_page.dart';
import '../../software/presentation/pages/software_page.dart';

/// The website's top-nav items, mirrored 1:1 in the bottom bar. [label] is the
/// site's wording (top nav); [shortLabel] fits a phone's bottom bar.
enum AppDestination {
  home('Home', 'Home', Icons.home_outlined, Icons.home_rounded, HomePage.new),
  portfolio('Portfolio', 'Portfolio', Icons.apps_outlined, Icons.apps_rounded, PortfolioPage.new),
  software('Software Solutions', 'Software', Icons.code_outlined, Icons.code_rounded, SoftwarePage.new),
  legal('Legal Advisory', 'Legal', Icons.balance_outlined, Icons.balance_rounded, LegalPage.new),
  academy('Academy', 'Academy', Icons.school_outlined, Icons.school_rounded, AcademyPage.new),
  contact('Contact', 'Contact', Icons.mail_outline_rounded, Icons.mail_rounded, ContactPage.new);

  const AppDestination(this.label, this.shortLabel, this.icon, this.selectedIcon, this.pageBuilder);

  final String label;
  final String shortLabel;
  final IconData icon;
  final IconData selectedIcon;
  final Widget Function({Key? key}) pageBuilder;
}
