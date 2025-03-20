import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class EmployeeRequestCard extends StatelessWidget {
  final String? title;
  final String? location;
  final String? policyName;
  final String? icon;
  final VoidCallback? emailCallback;
  final VoidCallback? phoneCallback;
  final VoidCallback? cellClicked;
  final bool isLoading;

  const EmployeeRequestCard({
    super.key,
    this.title,
    this.location,
    this.policyName,
    this.icon,
    this.emailCallback,
    this.phoneCallback,
    this.cellClicked,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent, // Ensures the Card's background remains visible
      borderRadius: BorderRadius.circular(12), // Ensures ripple follows shape
      child: InkWell(
        onTap: cellClicked,
        borderRadius: BorderRadius.circular(12), // Ripple effect matches card shape
        splashColor: Colors.blue.withOpacity(0.2), // Customize ripple color
        child: Card(
          color: CupertinoColors.white,
          shadowColor: CupertinoColors.inactiveGray,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          child: Stack(
            children: [
              Positioned.fill(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 8,
                    decoration: const BoxDecoration(
                      color: CupertinoColors.systemBlue,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    isLoading ? _buildShimmerCircle() : _buildIcon(),
                    const SizedBox(width: 16),
                    Expanded(
                      child: isLoading ? _buildShimmerText() : _buildInfoColumn(),
                    ),
                    const SizedBox(width: 8),
                    isLoading
                        ? _buildShimmerActions()
                        : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildActionButton(CupertinoIcons.phone, CupertinoColors.activeBlue, phoneCallback),
                        const SizedBox(width: 8),
                        _buildActionButton(CupertinoIcons.mail, CupertinoColors.activeGreen, emailCallback),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return CircleAvatar(
      radius: 24,
      backgroundColor: CupertinoColors.systemGrey4,
      child: ClipOval(
        child: icon != null && icon!.isNotEmpty
            ? Stack(
          children: [
            _buildShimmerCircle(),
            Image.network(
              icon!,
              fit: BoxFit.cover,
              width: 48,
              height: 48,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return _buildShimmerCircle();
              },
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.person,
                size: 24,
                color: CupertinoColors.black,
              ),
            ),
          ],
        )
            : Icon(Icons.person, size: 24, color: CupertinoColors.black),
      ),
    );
  }


  Widget _buildInfoColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title ?? '',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
        const SizedBox(height: 4),
        _buildInfoRow(Icons.location_city, location ?? ''),
        const SizedBox(height: 4),
        _buildInfoRow(Icons.shield, policyName ?? ''),
      ],
    );
  }

  /// ✅ Builds shimmer effect for text placeholders
  Widget _buildShimmerText() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildShimmerBox(width: 150, height: 16),
        const SizedBox(height: 8),
        _buildShimmerBox(width: 120, height: 14),
        const SizedBox(height: 8),
        _buildShimmerBox(width: 100, height: 14),
      ],
    );
  }

  /// ✅ Builds shimmer effect for action buttons
  Widget _buildShimmerActions() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildShimmerCircle(),
        const SizedBox(width: 8),
        _buildShimmerCircle(),
      ],
    );
  }

  /// ✅ Reusable shimmer box widget
  Widget _buildShimmerBox({double width = 100, double height = 14}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  /// ✅ Shimmer effect for action buttons
  Widget _buildShimmerCircle() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: CircleAvatar(
        backgroundColor: Colors.grey[300]!,
        radius: 24,
      ),
    );
  }

  /// ✅ Info row with icon and text
  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: CupertinoColors.inactiveGray, size: 18),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: CupertinoColors.inactiveGray,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            softWrap: false,
          ),
        ),
      ],
    );
  }

  /// ✅ Action button (phone/email)
  Widget _buildActionButton(IconData icon, Color color, VoidCallback? callback) {
    return Flexible(
      child: CircleAvatar(
        backgroundColor: color,
        radius: 24,
        child: IconButton(
          icon: Icon(icon, color: CupertinoColors.white),
          iconSize: 22,
          onPressed: callback,
          splashRadius: 24,
        ),
      ),
    );
  }
}
