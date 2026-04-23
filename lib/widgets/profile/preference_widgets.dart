import 'package:flutter/material.dart';

/// Toggle de préférence
class PreferenceToggle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool value;
  final IconData icon;
  final Function(bool) onChanged;

  const PreferenceToggle({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    required this.icon,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E3F).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFFFFFFF).withValues(alpha: 0.33),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFF4da6ff).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Color(0xFF4da6ff), size: 20),
          ),
          SizedBox(width: 12),

          // Title & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFF5F5F5),
                    fontFamily: 'Inter',
                  ),
                ),
                if (subtitle != null) ...[
                  SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9CA3AF),
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Toggle Switch
          Transform.scale(
            scale: 0.8,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: Color(0xFF4da6ff),
              inactiveThumbColor: Color(0xFF666666),
              inactiveTrackColor: Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dropdown de préférence
class PreferenceDropdown extends StatefulWidget {
  final String title;
  final String? subtitle;
  final String value;
  final List<String> options;
  final IconData icon;
  final Function(String) onChanged;

  const PreferenceDropdown({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    required this.options,
    required this.icon,
    required this.onChanged,
  });

  @override
  State<PreferenceDropdown> createState() => _PreferenceDropdownState();
}

class _PreferenceDropdownState extends State<PreferenceDropdown> {
  late String _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E3F).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFFFFFFF).withValues(alpha: 0.33),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFF4da6ff).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(widget.icon, color: Color(0xFF4da6ff), size: 20),
          ),
          SizedBox(width: 12),

          // Title & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFF5F5F5),
                    fontFamily: 'Inter',
                  ),
                ),
                if (widget.subtitle != null) ...[
                  SizedBox(height: 4),
                  Text(
                    widget.subtitle!,
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9CA3AF),
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Dropdown
          DropdownButton<String>(
            value: _selectedValue,
            items: widget.options
                .map(
                  (option) => DropdownMenuItem(
                    value: option,
                    child: Text(
                      option,
                      style: TextStyle(
                        color: Color(0xFFF5F5F5),
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _selectedValue = value);
                widget.onChanged(value);
              }
            },
            underline: SizedBox.shrink(),
            dropdownColor: Color(0xFF1E1E22),
            iconEnabledColor: Color(0xFF4da6ff),
          ),
        ],
      ),
    );
  }
}
