# PeakDay — Harm Reduction Reference App

A native iOS educational reference application providing research-backed pharmacokinetic data and drug interaction warnings.

## Overview

PeakDay is designed as a harm reduction tool that provides educational information about substance pharmacology. It does **NOT** provide medical advice, dosing guidance, or "safe time" calculations.

### What This App Does

- Provides peer-reviewed pharmacokinetic data for common substances
- Shows known dangerous drug interactions with mechanism explanations
- Links to primary research sources (PubMed citations)
- Offers educational information in a non-judgmental format

### What This App Does NOT Do

- Calculate "safe" doses or timing
- Provide medical advice
- Tell users when they're "back to normal" or "safe to drive"
- Make personalized predictions based on user data

## Technical Details

### Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

### Architecture

- **UI Framework**: SwiftUI
- **Architecture Pattern**: MVVM
- **Local Storage**: SwiftData
- **Dependencies**: None (native frameworks only)

### Project Structure

```
PeakDay/
├── App/
│   ├── PeakDayApp.swift       # App entry point
│   └── ContentView.swift       # Main tab view
├── Models/
│   ├── Enums.swift            # Categories, risk levels, etc.
│   ├── Citation.swift         # Research citation model
│   ├── Substance.swift        # Substance data model
│   ├── Interaction.swift      # Drug interaction model
│   └── UserProfile.swift      # Optional user context
├── Data/
│   ├── SubstanceDatabase.swift     # Database manager
│   ├── Substances_*.swift          # Substance data by category
│   └── InteractionMatrix.swift     # Interaction database
├── Views/
│   ├── Legal/
│   │   └── TermsGateView.swift     # Mandatory terms acceptance
│   ├── Browse/
│   │   ├── SubstanceListView.swift
│   │   └── SubstanceDetailView.swift
│   ├── Interactions/
│   │   ├── InteractionCheckerView.swift
│   │   └── InteractionResultView.swift
│   └── Profile/
│       └── ProfileView.swift
└── Resources/
    └── Assets.xcassets
```

## Data Sources

All pharmacokinetic data is derived from peer-reviewed sources including:

- **Goodman & Gilman's The Pharmacological Basis of Therapeutics** (2023)
- **Stahl's Essential Psychopharmacology** (2021)
- Primary research indexed in PubMed
- FDA drug monographs
- WHO clinical guidelines

Each data point includes citations that can be traced back to primary sources.

### Data Quality Indicators

Substances are marked with data quality levels:

- **Robust**: Extensive peer-reviewed research available
- **Moderate**: Adequate research with some gaps
- **Limited**: Limited human studies available
- **Very Limited**: Minimal human data (primarily animal studies)

## Substance Categories

The app includes data for substances in the following categories:

1. **Alcohol** - Ethanol with absorption variants
2. **Cannabinoids** - THC (smoked/edible), CBD
3. **Stimulants** - Caffeine, cocaine, amphetamines, MDMA
4. **Opioids** - Heroin, oxycodone, fentanyl, codeine, tramadol
5. **Benzodiazepines** - Alprazolam, diazepam, clonazepam
6. **Psychedelics** - LSD, psilocybin, DMT
7. **Dissociatives** - Ketamine, DXM, nitrous oxide
8. **Other** - Nicotine, GHB, zolpidem

## Interaction Matrix

The app documents dangerous drug combinations including:

### Life-Threatening Combinations

- Opioids + Benzodiazepines
- Opioids + Alcohol
- Alcohol + Benzodiazepines
- Alcohol + GHB
- MDMA + MAOIs (serotonin syndrome)

### Dangerous Combinations

- Cocaine + Alcohol (cocaethylene formation)
- MDMA + Tramadol (serotonin syndrome)
- DXM + Serotonergics

Each interaction includes:
- Mechanism explanation
- Risk level
- Potential effects
- Warnings
- Research citations

## Privacy

- **All data stored locally** on device
- **No analytics** or tracking
- **No network requests** for substance data
- **No account required**

## Legal Compliance

The app includes:

- Mandatory 18+ age gate
- Clear disclaimer that this is not medical advice
- Emergency resources (911, SAMHSA helpline)
- Educational framing throughout

## Building the Project

1. Open `PeakDay.xcodeproj` in Xcode 15+
2. Select your development team in Signing & Capabilities
3. Build and run on simulator or device

## Disclaimer

This application provides educational information about substance pharmacology based on peer-reviewed research. This information is provided for educational and harm reduction purposes only.

**This app does NOT constitute medical advice, diagnosis, or treatment recommendations.**

Always consult with qualified healthcare professionals regarding any medical conditions or substance use concerns.

If you or someone else is experiencing a medical emergency, call 911 (US) or your local emergency number immediately.

## Emergency Resources

- **Emergency Services**: 911
- **SAMHSA National Helpline**: 1-800-662-4357 (24/7, free, confidential)
- **Poison Control**: 1-800-222-1222

## License

This project is provided for educational purposes.
