/// Supported health types (must match iOS `mapTypes` string identifiers).
enum HealthDataType {
  // Activity / movement
  steps,
  distanceWalkingRunning,
  distanceCycling,
  flightsClimbed,
  walkingSpeed,
  walkingStepLength,
  walkingAsymmetryPercentage,
  walkingDoubleSupportPercentage,
  sixMinuteWalkTestDistance,

  // Energy
  activeEnergy,
  basalEnergy,
  restingEnergy, // alias of basalEnergy on iOS

  // Heart
  heartRate,
  restingHeartRate,
  heartRateVariabilitySDNN,
  heartRateVariabilityRMSSD, // iOS 27+
  heartRateRecoveryOneMinute, // iOS 16+
  vo2Max,
  oxygenSaturation,
  bloodOxygen, // alias of oxygenSaturation on iOS
  // Respiratory
  respiratoryRate,

  // Body
  bodyMass,
  height,
  bmi,
  bodyFatPercentage,
  leanBodyMass,
  waistCircumference, // iOS 16+
  bodyTemperature,

  // Glucose / insulin
  bloodGlucose,
  insulinDelivery, // iOS 16+
  // Blood pressure
  bloodPressureSystolic,
  bloodPressureDiastolic,
  bloodPressure, // correlation
  // Nutrition
  dietaryEnergyConsumed,
  dietaryCarbohydrates,
  dietaryFiber,
  dietarySugar,
  dietaryProtein,
  dietaryFatTotal,
  dietaryFatSaturated,
  dietaryFatMonounsaturated,
  dietaryFatPolyunsaturated,
  dietaryCholesterol,
  dietarySodium,
  dietaryPotassium,
  dietaryChloride,
  dietaryCaffeine,
  dietaryCalcium,
  dietaryIron,
  dietaryMagnesium,
  dietaryPhosphorus,
  dietaryVitaminA,
  dietaryVitaminB6,
  dietaryVitaminB12,
  dietaryVitaminC,
  dietaryVitaminD,
  dietaryVitaminE,
  dietaryVitaminK,
  dietaryThiamin,
  dietaryRiboflavin,
  dietaryNiacin,
  dietaryFolate,
  dietaryBiotin,
  dietaryPantothenicAcid,
  dietaryZinc,
  dietaryCopper,
  dietaryManganese,
  dietarySelenium,
  dietaryChromium,
  dietaryMolybdenum,
  dietaryIodine,
  dietaryWater,

  // Sleep / mindfulness
  sleep,
  mindfulSession,

  // Reproductive
  menstrualFlow,
  intermenstrualBleeding,
  infrequentMenstrualCycles, // iOS 16+
  irregularMenstrualCycles, // iOS 16+
  persistentIntermenstrualBleeding, // iOS 16+
  prolongedMenstrualPeriods, // iOS 16+
  cervicalMucusQuality,
  ovulationTestResult,
  progesteroneTestResult,
  sexualActivity,
  contraceptive,
  pregnancy,
  pregnancyTestResult,
  lactation,
  bleedingDuringPregnancy, // iOS 18+
  bleedingAfterPregnancy, // iOS 18+
  menopausalState, // iOS 27+
  bleedingAfterMenopause, // iOS 27+
  basalBodyTemperature,

  // Symptoms (iOS SDK after 0.17.0)
  abdominalCramps,
  acne,
  appetiteChanges,
  bladderIncontinence,
  bloating,
  breastPain,
  chestTightnessOrPain,
  chills,
  constipation,
  coughing,
  diarrhea,
  dizziness,
  drySkin,
  fainting,
  fatigue,
  fever,
  generalizedBodyAche,
  hairLoss,
  headache,
  heartburn,
  hotFlashes,
  lossOfSmell,
  lossOfTaste,
  lowerBackPain,
  memoryLapse,
  moodChanges,
  nausea,
  nightSweats,
  pelvicPain,
  rapidPoundingOrFlutteringHeartbeat,
  runnyNose,
  shortnessOfBreath,
  sinusCongestion,
  skippedHeartbeat,
  sleepChanges,
  soreThroat,
  vaginalDryness,
  vomiting,
  wheezing,

  // Health events (iOS SDK after 0.17.0)
  appleStandHour,
  appleWalkingSteadinessEvent,
  highHeartRateEvent,
  lowHeartRateEvent,
  irregularHeartRhythmEvent,
  lowCardioFitnessEvent,
  hypertensionEvent, // iOS 26.2+
  sleepApneaEvent, // iOS 18+
  environmentalAudioExposureEvent,
  headphoneAudioExposureEvent,
  handwashingEvent,
  toothbrushingEvent,

  // Running dynamics (iOS 16+)
  runningPower,
  runningVerticalOscillation,
  runningGroundContactTime,

  // Cycling (iOS 17+)
  cyclingPower,
  cyclingCadence,
  cyclingSpeed,
  cyclingFunctionalThresholdPower,

  // Workouts
  workout,
  workoutEffortScore, // iOS 18+
  estimatedWorkoutEffortScore, // iOS 18+
}

extension HealthDataTypeId on HealthDataType {
  /// String identifier passed to the iOS plugin. Must match Swift switch-cases.
  String get id {
    switch (this) {
      case HealthDataType.steps:
        return 'steps';
      case HealthDataType.distanceWalkingRunning:
        return 'distanceWalkingRunning';
      case HealthDataType.distanceCycling:
        return 'distanceCycling';
      case HealthDataType.flightsClimbed:
        return 'flightsClimbed';
      case HealthDataType.walkingSpeed:
        return 'walkingSpeed';
      case HealthDataType.walkingStepLength:
        return 'walkingStepLength';
      case HealthDataType.walkingAsymmetryPercentage:
        return 'walkingAsymmetryPercentage';
      case HealthDataType.walkingDoubleSupportPercentage:
        return 'walkingDoubleSupportPercentage';
      case HealthDataType.sixMinuteWalkTestDistance:
        return 'sixMinuteWalkTestDistance';

      // Energy
      case HealthDataType.activeEnergy:
        return 'activeEnergy';
      case HealthDataType.basalEnergy:
        return 'basalEnergy';
      case HealthDataType.restingEnergy:
        return 'restingEnergy';

      // Heart
      case HealthDataType.heartRate:
        return 'heartRate';
      case HealthDataType.restingHeartRate:
        return 'restingHeartRate';
      case HealthDataType.heartRateVariabilitySDNN:
        return 'heartRateVariabilitySDNN';
      case HealthDataType.heartRateVariabilityRMSSD:
        return 'heartRateVariabilityRMSSD';
      case HealthDataType.heartRateRecoveryOneMinute:
        return 'heartRateRecoveryOneMinute';
      case HealthDataType.vo2Max:
        return 'vo2Max';
      case HealthDataType.oxygenSaturation:
        return 'oxygenSaturation';
      case HealthDataType.bloodOxygen:
        return 'bloodOxygen';

      // Respiratory
      case HealthDataType.respiratoryRate:
        return 'respiratoryRate';

      // Body
      case HealthDataType.bodyMass:
        return 'bodyMass';
      case HealthDataType.height:
        return 'height';
      case HealthDataType.bmi:
        return 'bmi';
      case HealthDataType.bodyFatPercentage:
        return 'bodyFatPercentage';
      case HealthDataType.leanBodyMass:
        return 'leanBodyMass';
      case HealthDataType.waistCircumference:
        return 'waistCircumference';
      case HealthDataType.bodyTemperature:
        return 'bodyTemperature';

      // Glucose / insulin
      case HealthDataType.bloodGlucose:
        return 'bloodGlucose';
      case HealthDataType.insulinDelivery:
        return 'insulinDelivery';

      // Blood pressure
      case HealthDataType.bloodPressureSystolic:
        return 'bloodPressureSystolic';
      case HealthDataType.bloodPressureDiastolic:
        return 'bloodPressureDiastolic';
      case HealthDataType.bloodPressure:
        return 'bloodPressure';

      // Nutrition
      case HealthDataType.dietaryEnergyConsumed:
        return 'dietaryEnergyConsumed';
      case HealthDataType.dietaryCarbohydrates:
        return 'dietaryCarbohydrates';
      case HealthDataType.dietaryFiber:
        return 'dietaryFiber';
      case HealthDataType.dietarySugar:
        return 'dietarySugar';
      case HealthDataType.dietaryProtein:
        return 'dietaryProtein';
      case HealthDataType.dietaryFatTotal:
        return 'dietaryFatTotal';
      case HealthDataType.dietaryFatSaturated:
        return 'dietaryFatSaturated';
      case HealthDataType.dietaryFatMonounsaturated:
        return 'dietaryFatMonounsaturated';
      case HealthDataType.dietaryFatPolyunsaturated:
        return 'dietaryFatPolyunsaturated';
      case HealthDataType.dietaryCholesterol:
        return 'dietaryCholesterol';
      case HealthDataType.dietarySodium:
        return 'dietarySodium';
      case HealthDataType.dietaryPotassium:
        return 'dietaryPotassium';
      case HealthDataType.dietaryChloride:
        return 'dietaryChloride';
      case HealthDataType.dietaryCaffeine:
        return 'dietaryCaffeine';
      case HealthDataType.dietaryCalcium:
        return 'dietaryCalcium';
      case HealthDataType.dietaryIron:
        return 'dietaryIron';
      case HealthDataType.dietaryMagnesium:
        return 'dietaryMagnesium';
      case HealthDataType.dietaryPhosphorus:
        return 'dietaryPhosphorus';
      case HealthDataType.dietaryVitaminA:
        return 'dietaryVitaminA';
      case HealthDataType.dietaryVitaminB6:
        return 'dietaryVitaminB6';
      case HealthDataType.dietaryVitaminB12:
        return 'dietaryVitaminB12';
      case HealthDataType.dietaryVitaminC:
        return 'dietaryVitaminC';
      case HealthDataType.dietaryVitaminD:
        return 'dietaryVitaminD';
      case HealthDataType.dietaryVitaminE:
        return 'dietaryVitaminE';
      case HealthDataType.dietaryVitaminK:
        return 'dietaryVitaminK';
      case HealthDataType.dietaryThiamin:
        return 'dietaryThiamin';
      case HealthDataType.dietaryRiboflavin:
        return 'dietaryRiboflavin';
      case HealthDataType.dietaryNiacin:
        return 'dietaryNiacin';
      case HealthDataType.dietaryFolate:
        return 'dietaryFolate';
      case HealthDataType.dietaryBiotin:
        return 'dietaryBiotin';
      case HealthDataType.dietaryPantothenicAcid:
        return 'dietaryPantothenicAcid';
      case HealthDataType.dietaryZinc:
        return 'dietaryZinc';
      case HealthDataType.dietaryCopper:
        return 'dietaryCopper';
      case HealthDataType.dietaryManganese:
        return 'dietaryManganese';
      case HealthDataType.dietarySelenium:
        return 'dietarySelenium';
      case HealthDataType.dietaryChromium:
        return 'dietaryChromium';
      case HealthDataType.dietaryMolybdenum:
        return 'dietaryMolybdenum';
      case HealthDataType.dietaryIodine:
        return 'dietaryIodine';
      case HealthDataType.dietaryWater:
        return 'dietaryWater';

      // Sleep / mindfulness
      case HealthDataType.sleep:
        return 'sleep';
      case HealthDataType.mindfulSession:
        return 'mindfulSession';

      // Reproductive
      case HealthDataType.menstrualFlow:
        return 'menstrualFlow';
      case HealthDataType.intermenstrualBleeding:
        return 'intermenstrualBleeding';
      case HealthDataType.infrequentMenstrualCycles:
        return 'infrequentMenstrualCycles';
      case HealthDataType.irregularMenstrualCycles:
        return 'irregularMenstrualCycles';
      case HealthDataType.persistentIntermenstrualBleeding:
        return 'persistentIntermenstrualBleeding';
      case HealthDataType.prolongedMenstrualPeriods:
        return 'prolongedMenstrualPeriods';
      case HealthDataType.cervicalMucusQuality:
        return 'cervicalMucusQuality';
      case HealthDataType.ovulationTestResult:
        return 'ovulationTestResult';
      case HealthDataType.progesteroneTestResult:
        return 'progesteroneTestResult';
      case HealthDataType.sexualActivity:
        return 'sexualActivity';
      case HealthDataType.contraceptive:
        return 'contraceptive';
      case HealthDataType.pregnancy:
        return 'pregnancy';
      case HealthDataType.pregnancyTestResult:
        return 'pregnancyTestResult';
      case HealthDataType.lactation:
        return 'lactation';
      case HealthDataType.bleedingDuringPregnancy:
        return 'bleedingDuringPregnancy';
      case HealthDataType.bleedingAfterPregnancy:
        return 'bleedingAfterPregnancy';
      case HealthDataType.menopausalState:
        return 'menopausalState';
      case HealthDataType.bleedingAfterMenopause:
        return 'bleedingAfterMenopause';
      case HealthDataType.basalBodyTemperature:
        return 'basalBodyTemperature';

      // Symptoms (iOS SDK after 0.17.0)
      case HealthDataType.abdominalCramps:
        return 'abdominalCramps';
      case HealthDataType.acne:
        return 'acne';
      case HealthDataType.appetiteChanges:
        return 'appetiteChanges';
      case HealthDataType.bladderIncontinence:
        return 'bladderIncontinence';
      case HealthDataType.bloating:
        return 'bloating';
      case HealthDataType.breastPain:
        return 'breastPain';
      case HealthDataType.chestTightnessOrPain:
        return 'chestTightnessOrPain';
      case HealthDataType.chills:
        return 'chills';
      case HealthDataType.constipation:
        return 'constipation';
      case HealthDataType.coughing:
        return 'coughing';
      case HealthDataType.diarrhea:
        return 'diarrhea';
      case HealthDataType.dizziness:
        return 'dizziness';
      case HealthDataType.drySkin:
        return 'drySkin';
      case HealthDataType.fainting:
        return 'fainting';
      case HealthDataType.fatigue:
        return 'fatigue';
      case HealthDataType.fever:
        return 'fever';
      case HealthDataType.generalizedBodyAche:
        return 'generalizedBodyAche';
      case HealthDataType.hairLoss:
        return 'hairLoss';
      case HealthDataType.headache:
        return 'headache';
      case HealthDataType.heartburn:
        return 'heartburn';
      case HealthDataType.hotFlashes:
        return 'hotFlashes';
      case HealthDataType.lossOfSmell:
        return 'lossOfSmell';
      case HealthDataType.lossOfTaste:
        return 'lossOfTaste';
      case HealthDataType.lowerBackPain:
        return 'lowerBackPain';
      case HealthDataType.memoryLapse:
        return 'memoryLapse';
      case HealthDataType.moodChanges:
        return 'moodChanges';
      case HealthDataType.nausea:
        return 'nausea';
      case HealthDataType.nightSweats:
        return 'nightSweats';
      case HealthDataType.pelvicPain:
        return 'pelvicPain';
      case HealthDataType.rapidPoundingOrFlutteringHeartbeat:
        return 'rapidPoundingOrFlutteringHeartbeat';
      case HealthDataType.runnyNose:
        return 'runnyNose';
      case HealthDataType.shortnessOfBreath:
        return 'shortnessOfBreath';
      case HealthDataType.sinusCongestion:
        return 'sinusCongestion';
      case HealthDataType.skippedHeartbeat:
        return 'skippedHeartbeat';
      case HealthDataType.sleepChanges:
        return 'sleepChanges';
      case HealthDataType.soreThroat:
        return 'soreThroat';
      case HealthDataType.vaginalDryness:
        return 'vaginalDryness';
      case HealthDataType.vomiting:
        return 'vomiting';
      case HealthDataType.wheezing:
        return 'wheezing';

      // Health events (iOS SDK after 0.17.0)
      case HealthDataType.appleStandHour:
        return 'appleStandHour';
      case HealthDataType.appleWalkingSteadinessEvent:
        return 'appleWalkingSteadinessEvent';
      case HealthDataType.highHeartRateEvent:
        return 'highHeartRateEvent';
      case HealthDataType.lowHeartRateEvent:
        return 'lowHeartRateEvent';
      case HealthDataType.irregularHeartRhythmEvent:
        return 'irregularHeartRhythmEvent';
      case HealthDataType.lowCardioFitnessEvent:
        return 'lowCardioFitnessEvent';
      case HealthDataType.hypertensionEvent:
        return 'hypertensionEvent';
      case HealthDataType.sleepApneaEvent:
        return 'sleepApneaEvent';
      case HealthDataType.environmentalAudioExposureEvent:
        return 'environmentalAudioExposureEvent';
      case HealthDataType.headphoneAudioExposureEvent:
        return 'headphoneAudioExposureEvent';
      case HealthDataType.handwashingEvent:
        return 'handwashingEvent';
      case HealthDataType.toothbrushingEvent:
        return 'toothbrushingEvent';

      // Running dynamics (iOS 16+)
      case HealthDataType.runningPower:
        return 'runningPower';
      case HealthDataType.runningVerticalOscillation:
        return 'runningVerticalOscillation';
      case HealthDataType.runningGroundContactTime:
        return 'runningGroundContactTime';

      // Cycling (iOS 17+)
      case HealthDataType.cyclingPower:
        return 'cyclingPower';
      case HealthDataType.cyclingCadence:
        return 'cyclingCadence';
      case HealthDataType.cyclingSpeed:
        return 'cyclingSpeed';
      case HealthDataType.cyclingFunctionalThresholdPower:
        return 'cyclingFunctionalThresholdPower';

      // Workouts
      case HealthDataType.workout:
        return 'workout';
      case HealthDataType.workoutEffortScore:
        return 'workoutEffortScore';
      case HealthDataType.estimatedWorkoutEffortScore:
        return 'estimatedWorkoutEffortScore';
    }
  }
}
