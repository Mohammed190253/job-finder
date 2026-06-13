import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';

/// Custom Button Widget
Widget defaultButton({
  double width = double.infinity,
  Color background = Colors.blue,
  bool isUpperCase = true,
  double radius = 10.0,
  required VoidCallback onPressed,
  required String text,
}) {
  return Container(
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      color: background,
    ),
    child: MaterialButton(
      onPressed: onPressed,
      child: Text(
        isUpperCase ? text.toUpperCase() : text,
        style: const TextStyle(color: Colors.white),
      ),
    ),
  );
}

/// Custom Text Form Field Widget
Widget defaultFormField({
  required TextEditingController controller,
  required TextInputType keyboardType,
  bool isPassword = false,
  Function(String)? onSubmit,
  Function(String)? onChange,
  required String? Function(String?)? validate,
  required String label,
  required IconData prefix,
  IconData? suffix,
  VoidCallback? suffixPressed,
  VoidCallback? onTap,
  bool isEnabled = true,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    obscureText: isPassword,
    onFieldSubmitted: onSubmit,
    onChanged: onChange,
    onTap: onTap,
    enabled: isEnabled,
    validator: validate,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(prefix),
      suffixIcon: suffix != null
          ? IconButton(
        icon: Icon(suffix),
        onPressed: suffixPressed,
      )
          : null,
      border: const OutlineInputBorder(),
    ),
  );
}

/// Specialized Password Field Widget
Widget passwordField({
  required TextEditingController controller,
  required FormFieldValidator<String> validate,
  required String label,
  required IconData prefix,
  required bool isPasswordVisible,
  required VoidCallback toggleVisibility,
  bool isEnabled = true,
  Color? color,
}) {
  return defaultFormField(
    controller: controller,
    keyboardType: TextInputType.visiblePassword,
    isPassword: !isPasswordVisible,
    validate: validate,
    label: label,
    prefix: prefix,
    suffix: isPasswordVisible ? Icons.visibility : Icons.visibility_off,
    suffixPressed: toggleVisibility,
    isEnabled: isEnabled,
  );
}

/// Log-In Name Field Widget
Widget logNameButton({
  required TextEditingController controller,
  required TextInputType type,
  bool isPassword = false,
  Function(String)? onSubmit,
  Function(String)? onChange,
  required String? Function(String?)? validate,
  required String label,
  required IconData prefix,
  IconData? suffix,
  VoidCallback? suffixPressed,
  VoidCallback? onTap,
  Color? color,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: type,
    obscureText: isPassword,
    onFieldSubmitted: onSubmit,
    onChanged: onChange,
    onTap: onTap,
    validator: validate,
    decoration: InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color : Colors.blue) ,
      prefixIcon: Icon(prefix , color: Colors.blue,),
      suffixIcon: suffix != null
          ? IconButton(
        onPressed: suffixPressed,
        icon: Icon(suffix, color: Colors.blue,),
      )
          : null,
      border: const OutlineInputBorder(),
    ),

  );
}

/// Log-In Access Button Widget
Widget logButtonAccess({
  double width = double.infinity,
  Color background = Colors.blue,
  bool isUpperCase = true,
  double radius = 10.0,
  required VoidCallback function,
  required String text,
}) {
  return Container(
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(radius),
      color: background,
    ),
    child: MaterialButton(
      onPressed: function,
      child: Text(
        isUpperCase ? text.toUpperCase() : text,
        style: const TextStyle(color: Colors.white),
      ),
    ),
  );
}

/// Log-In Password Field Widget
Widget logPassButton({
  required TextEditingController controller,
  required TextInputType type,
  bool isPassword = false,
  Function(String)? onSubmit,
  Function(String)? onChange,
  required String? Function(String?)? validate,
  required String label,
  required IconData prefix,
  IconData? suffix,
  VoidCallback? suffixPressed,
  VoidCallback? onTap,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: type,
    obscureText: isPassword,
    onFieldSubmitted: onSubmit,
    onChanged: onChange,
    onTap: onTap,
    validator: validate,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(prefix),
      suffixIcon: suffix != null
          ? IconButton(
        onPressed: suffixPressed,
        icon: Icon(suffix),
      )
          : null,
      border: const OutlineInputBorder(),
    ),
  );
}

/// Navigation Helper - Pushes a new screen
void navigateTo(BuildContext context, Widget widget) {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => widget),
  );
}

/// Navigation Helper - Pushes and removes all previous screens
void navigateAndFinish(BuildContext context, Widget widget) {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => widget),
        (route) => false,
  );
}

/// Toast Message Helper
void showToast({
  required String text,
  required ToastStates state,
}) {
  Fluttertoast.showToast(
    msg: text,
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.BOTTOM,
    timeInSecForIosWeb: 5,
    backgroundColor: chooseToastColor(state),
    textColor: Colors.white,
    fontSize: 16.0,
  );
}

/// Enum for Toast States
enum ToastStates { SUCCESS, ERROR, WARNING }

/// Helper Function to Choose Toast Color Based on State
Color chooseToastColor(ToastStates state) {
  switch (state) {
    case ToastStates.SUCCESS:
      return Colors.green;
    case ToastStates.ERROR:
      return Colors.red;
    case ToastStates.WARNING:
      return Colors.amber;
  }
}


Widget registerName({
  required TextEditingController controller,
}) => TextFormField(
  controller: controller,
  keyboardType: TextInputType.text,
  decoration: InputDecoration(
    labelText: 'Enter Your Full name',
    prefixIcon: Icon(Icons.person_outline_sharp),
  ),
  validator: (value) {
    if (value == null || value.isEmpty)
    {
      return 'Full name is required';
    }
    return null ;
  },
);




Widget phoneNumberFiled ({
  required TextEditingController controller,
}) => TextFormField(
  controller: controller,
  keyboardType: TextInputType.number,
  decoration: InputDecoration(
    labelText: ' Enter your phone number',
    prefixIcon: Icon(Icons.phone),
  ),
  validator: (value)
  {
    if (value == null || value.isEmpty)
    {
      return 'Enter your Number';
    }
    return null;
  },
);


Widget collageIdFiled ({
  required TextEditingController controller,
}) => TextFormField(
  controller: controller,
  keyboardType: TextInputType.number,
  decoration: InputDecoration(
    labelText: ' Collage ID',
    prefixIcon: Icon(Icons.school),
  ),
  validator: (value)
  {
    if (value == null || value.isEmpty)
    {
      return 'Enter your Collage ID';
    }
    return null;
  },
);

Widget gpaFiled({
  required TextEditingController controller,
}) => TextFormField(
  controller: controller,
  keyboardType: TextInputType.number,
  decoration: InputDecoration(
    labelText: ' GPA',
    prefixIcon: Icon(Icons.star),
  ),
  validator: (value)
  {
    if (value == null || value.isEmpty)
    {
      return ' GPA is reguired';
    }
    final gpa = double.tryParse(value);
    if (gpa == null || gpa <50 || gpa >100)
    {
      return 'It must be between (50-100)';
    }
    return null;
  },
);

Widget intentionsFiled({
  required List<String> options,
  required List<bool> selectedOptions,
  required Function(List<bool>) onChange,
}) =>    Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const Text('What are your intentions?', style: TextStyle(fontSize: 16)),
    ...List.generate(options.length, (index) =>
        CheckboxListTile(
          title: Text(options[index]),
          value: selectedOptions[index],
          onChanged: (value) {
            selectedOptions[index] = value ?? false;
            onChange(selectedOptions);
          },
        ),

    ),
  ],
);

Widget daysSelectionsFiled({
  required List<String> days,
  required List<String> selectedDays,
  required Function(List<String>) onDaysSelected
}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('Select at least 3 days',
      style: TextStyle(
        fontSize: 16.0,),
    ),
    Wrap(
      spacing: 8.0,
      children: days.map((day) {
        return FilterChip(
          label: Text(day),
          selected: selectedDays.contains(day),
          onSelected: (selected) {
            if (selected) {
              if (selectedDays.length < 3 || selectedDays.contains(day)) {
                selectedDays.add(day);
              }
            } else {
              selectedDays.remove(day);
            }
            onDaysSelected(selectedDays);
          },
        );
      }).toList(),
    ),
  ],
);

