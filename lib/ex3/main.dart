import 'package:material_ui/material_ui.dart';
import 'data/profile_data.dart';
import 'ui/screens/profile.dart';
 
void main() {
  runApp( MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProfileApp(profile: ronanProfile)
    ),
  );
}
