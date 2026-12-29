import 'package:material_ui/material_ui.dart';
import '../theme/theme.dart';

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

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.labelText, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: hidden,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          decoration: InputDecoration(
            suffixIcon: widget.isObscure
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        hidden = !hidden;
                      });
                    },
                    icon: Icon(
                      hidden ? Icons.visibility_off : Icons.visibility,
                      color: kPrimary,
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}