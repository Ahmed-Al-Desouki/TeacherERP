import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppGradients {
  static const LinearGradient royalHero = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: [AppColors.royalHeroStart, AppColors.royalHeroEnd],
  );

  static const LinearGradient authHero = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: [AppColors.authHeroStart, AppColors.authHeroEnd],
  );

  static const LinearGradient criticalHero = LinearGradient(
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
    colors: [AppColors.criticalHeroStart, AppColors.criticalHeroEnd],
  );
}
