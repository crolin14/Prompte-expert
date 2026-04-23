import 'package:flutter/material.dart';

class EditableField extends StatefulWidget {
  final String label;
  final String value;
  final bool editable;
  final IconData icon;
  final Function(String)? onSaved;
  final int maxLines;
  final TextInputType keyboardType;
  final bool isEditing;

  const EditableField({
    super.key,
    required this.label,
    required this.value,
    required this.editable,
    required this.icon,
    this.onSaved,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.isEditing = false,
  });

  @override
  State<EditableField> createState() => _EditableFieldState();
}

class _EditableFieldState extends State<EditableField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditable = widget.editable && widget.isEditing;

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF1E1E3F).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isEditable
              ? Color(0xFF4da6ff)
              : Color(0xFFFFFFFF).withValues(alpha: 0.33),
          width: isEditable ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label avec icône
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Color(0xFF4da6ff).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(widget.icon, color: Color(0xFF4da6ff), size: 16),
              ),
              SizedBox(width: 12),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9CA3AF),
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                ),
              ),
              if (!widget.editable) SizedBox(width: 8),
              if (!widget.editable)
                Icon(Icons.lock, size: 12, color: Color(0xFF9CA3AF)),
            ],
          ),
          SizedBox(height: 8),

          // Champ texte
          isEditable
              ? TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  keyboardType: widget.keyboardType,
                  maxLines: widget.maxLines,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFF5F5F5),
                    fontFamily: 'Inter',
                  ),
                  decoration: InputDecoration(
                    hintText: 'Entrez ${widget.label.toLowerCase()}',
                    hintStyle: TextStyle(
                      color: Color(0xFF666666),
                      fontFamily: 'Inter',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: Color(0xFF4da6ff),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(
                        color: Color(0xFF4da6ff),
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Color(0xFF0A0A0B),
                    contentPadding: EdgeInsets.all(12),
                  ),
                  onChanged: (value) {
                    if (widget.onSaved != null) {
                      widget.onSaved!(value);
                    }
                  },
                )
              : Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Color(0xFF0A0A0B),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _controller.text.isEmpty ? 'Non défini' : _controller.text,
                    style: TextStyle(
                      fontSize: 14,
                      color: _controller.text.isEmpty
                          ? Color(0xFF666666)
                          : Color(0xFFF5F5F5),
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
