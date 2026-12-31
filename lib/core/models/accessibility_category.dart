import 'package:flutter/material.dart';

class AccessibilityCategory {
  final String id;
  final String label;
  final String description;
  final IconData icon;
  final int verifiedCount;

  const AccessibilityCategory({
    required this.id,
    required this.label,
    required this.description,
    required this.icon,
    required this.verifiedCount,
  });

  static const List<AccessibilityCategory> defaults = [
    AccessibilityCategory(
      id: 'wheelchair_access',
      label: 'Wheelchair Access',
      description: 'Step-free entrances, wide doorways & turning spaces.',
      icon: Icons.accessible_rounded,
      verifiedCount: 42,
    ),
    AccessibilityCategory(
      id: 'ramps',
      label: 'Ramps',
      description: 'Gentle-slope ramps with sturdy handrails & non-slip surfaces.',
      icon: Icons.trending_up_rounded,
      verifiedCount: 38,
    ),
    AccessibilityCategory(
      id: 'footpaths',
      label: 'Footpaths',
      description: 'Smooth, obstacle-free sidewalks with tactile paving.',
      icon: Icons.directions_walk_rounded,
      verifiedCount: 29,
    ),
    AccessibilityCategory(
      id: 'elevators',
      label: 'Elevators',
      description: 'Working lifts with braille buttons & audio floor alerts.',
      icon: Icons.elevator_rounded,
      verifiedCount: 24,
    ),
    AccessibilityCategory(
      id: 'parking',
      label: 'Parking',
      description: 'Reserved accessible parking bays near main entrances.',
      icon: Icons.local_parking_rounded,
      verifiedCount: 31,
    ),
    AccessibilityCategory(
      id: 'public_facilities',
      label: 'Public Facilities',
      description: 'Accessible restrooms, seating areas & help desks.',
      icon: Icons.wc_rounded,
      verifiedCount: 27,
    ),
  ];
}
