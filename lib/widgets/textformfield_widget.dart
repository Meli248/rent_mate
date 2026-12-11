import 'package:material_ui/material_ui.dart';

class MyTextFormField extends StatefulWidget {
  const MyTextFormField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.validator,
    this.isObscure = false,
    this.keyboardType = TextInputType.text,
  });

  final TextEditingController controller;
  final String labelText;
  final String? Function(String?) validator;
  final bool isObscure;
  final TextInputType keyboardType;

  @override
  State<MyTextFormField> createState() => _MyTextFormFieldState();
}

class _MyTextFormFieldState extends State<MyTextFormField> {
  late bool hidden = widget.isObscure;

  OutlineInputBorder border(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide(color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.labelText,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E2A3A),
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: hidden,
          keyboardType: widget.keyboardType,
          cursorColor: const Color(0xFF5E83A0),
          validator: widget.validator,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFF3F5F9),
            suffixIcon: widget.isObscure
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        hidden = !hidden;
                      });
                    },
                    icon: Icon(
                      hidden ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xFF5E83A0),
                    ),
                  )
                : null,
            enabledBorder: border(const Color(0xFFD5DCE6)),
            focusedBorder: border(const Color(0xFF5E83A0)),
            errorBorder: border(Colors.redAccent),
            focusedErrorBorder: border(Colors.redAccent),
          ),
        ),
      ],
    );
  }
}