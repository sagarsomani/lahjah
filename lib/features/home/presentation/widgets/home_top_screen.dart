import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class HomeTopScreen extends StatefulWidget {
  const HomeTopScreen({super.key});

  @override
  State<HomeTopScreen> createState() => _HomeTopScreenState();
}

class _HomeTopScreenState extends State<HomeTopScreen> {
  String _locationText = "Fetching location...";
  int _notificationCount = 3;

  final List<Map<String, String>> _notifications = [
    {
      "title": "New course available",
      "body": "Intensive Arabic Program is now open.",
    },
    {"title": "Booking confirmed", "body": "Your stay in Riyadh is confirmed."},
    {
      "title": "Weekend Discount 🏷️",
      "body": "Get 15% off all Cultural packages.",
    },
  ];

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    try {
      // 1. Check if location service is ON
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _setLocation("Location service is off");
        return;
      }

      // 2. Check / request permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _setLocation("Location permission denied");
          return;
        }
      }
      if (permission == LocationPermission.deniedForever) {
        _setLocation("Enable location in settings");
        return;
      }

      // 3. Get coordinates with a 10-second timeout
      final Position position =
          await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.medium,
          ).timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw Exception("Location request timed out"),
          );

      // 4. Reverse-geocode
      final List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        final Placemark p = placemarks.first;
        final String city = (p.locality?.isNotEmpty == true)
            ? p.locality!
            : (p.subAdministrativeArea ?? '');
        final String country = p.country ?? '';
        final String result = [
          city,
          country,
        ].where((s) => s.isNotEmpty).join(', ');
        _setLocation(result.isNotEmpty ? result : "Unknown location");
      } else {
        _setLocation("Unknown location");
      }
    } catch (e) {
      _setLocation("Could not get location");
    }
  }

  void _setLocation(String text) {
    if (mounted) setState(() => _locationText = text);
  }

  void _openNotifications() {
    // Clear badge before opening sheet
    if (mounted) setState(() => _notificationCount = 0);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _NotificationSheet(notifications: _notifications),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.location_on_outlined, size: 20, color: Colors.black87),
        const SizedBox(width: 6),

        // Location text — shrinks if long, never overflows
        Expanded(
          child: Text(
            _locationText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),

        const SizedBox(width: 10),

        // Notification bell + badge
        GestureDetector(
          onTap: _openNotifications,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: const Color(0xffF7F7F7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.notifications_none_rounded, size: 22),
              ),
              if (_notificationCount > 0)
                Positioned(
                  right: -3,
                  top: -3,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "$_notificationCount",
                      style: const TextStyle(
                        fontSize: 9,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// NOTIFICATION BOTTOM SHEET
// ─────────────────────────────────────────────
class _NotificationSheet extends StatelessWidget {
  final List<Map<String, String>> notifications;
  const _NotificationSheet({required this.notifications});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            "Notifications",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),

          if (notifications.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: Text("No notifications")),
            )
          else
            ...notifications.map(
              (n) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xffE8F0FE),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.campaign_outlined,
                    color: Color(0xff4A6CF7),
                    size: 20,
                  ),
                ),
                title: Text(
                  n["title"] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                subtitle: Text(
                  n["body"] ?? '',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
