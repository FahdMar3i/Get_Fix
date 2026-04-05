import 'package:flutter/material.dart';

enum Specialty {
  electrician,
  plumber,
  hvac,
  applianceRepair,
  carpentry,
  painting,
  generalHandyman,
  cleaning,
  pestControl,
  landscaping,
  satelliteInstallation,
  securitySystems,
  smartHomeSetup,
  furnitureAssembly,
  poolMaintenance,
  welding,
  glassRepair,
  locksmith;

  // Helper method to convert any string (title, enum name, etc.) to Specialty enum
  static Specialty? fromString(String? value) {
    if (value == null || value.isEmpty) return null;

    // 1. Try to match by enum name (case-insensitive)
    for (var type in Specialty.values) {
      if (type.name.toLowerCase() == value.toLowerCase().replaceAll(' ', '')) {
        return type;
      }
    }

    // 2. Try to match by display name (case-insensitive)
    for (var type in Specialty.values) {
      if (type.displayName.toLowerCase() == value.toLowerCase()) {
        return type;
      }
    }

    // 3. Handle specific common cases or variations
    final normalized = value.toLowerCase().trim();
    if (normalized.contains('plumb')) return Specialty.plumber;
    if (normalized.contains('electr')) return Specialty.electrician;
    if (normalized.contains('air condition') || normalized.contains('hvac')) return Specialty.hvac;
    if (normalized.contains('carpent')) return Specialty.carpentry;
    if (normalized.contains('paint')) return Specialty.painting;
    if (normalized.contains('clean')) return Specialty.cleaning;

    return null;
  }

  // Helper method to convert the enum to a human-readable title
  String get displayName {
    switch (this) {
      case Specialty.electrician:
        return 'Electrician';
      case Specialty.plumber:
        return 'Plumber';
      case Specialty.hvac:
        return 'HVAC Technician';
      case Specialty.applianceRepair:
        return 'Appliance Repair';
      case Specialty.carpentry:
        return 'Carpenter';
      case Specialty.painting:
        return 'Painter';
      case Specialty.generalHandyman:
        return 'General Handyman';
      case Specialty.cleaning:
        return 'Cleaning Services';
      case Specialty.pestControl:
        return 'Pest Control';
      case Specialty.landscaping:
        return 'Landscaping';
      case Specialty.satelliteInstallation:
        return 'Satellite Installation';
      case Specialty.securitySystems:
        return 'Security Systems';
      case Specialty.smartHomeSetup:
        return 'Smart Home Setup';
      case Specialty.furnitureAssembly:
        return 'Furniture Assembly';
      case Specialty.poolMaintenance:
        return 'Pool Maintenance';
      case Specialty.welding:
        return 'Welding';
      case Specialty.glassRepair:
        return 'Glass Repair';
      case Specialty.locksmith:
        return 'Locksmith';
    }
  }

  // Helper method to get the corresponding icon for each specialty
  IconData get icon {
    switch (this) {
      case Specialty.electrician:
        return Icons.electrical_services;
      case Specialty.plumber:
        return Icons.plumbing;
      case Specialty.hvac:
        return Icons.ac_unit;
      case Specialty.applianceRepair:
        return Icons.home_repair_service;
      case Specialty.carpentry:
        return Icons.carpenter;
      case Specialty.painting:
        return Icons.format_paint;
      case Specialty.generalHandyman:
        return Icons.build;
      case Specialty.cleaning:
        return Icons.cleaning_services;
      case Specialty.pestControl:
        return Icons.bug_report;
      case Specialty.landscaping:
        return Icons.landscape;
      case Specialty.satelliteInstallation:
        return Icons.settings_input_antenna;
      case Specialty.securitySystems:
        return Icons.security;
      case Specialty.smartHomeSetup:
        return Icons.devices;
      case Specialty.furnitureAssembly:
        return Icons.chair_alt;
      case Specialty.poolMaintenance:
        return Icons.pool;
      case Specialty.welding:
        return Icons.hardware;
      case Specialty.glassRepair:
        return Icons.window;
      case Specialty.locksmith:
        return Icons.lock;
    }
  }
}
