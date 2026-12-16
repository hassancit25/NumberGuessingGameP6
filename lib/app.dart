import 'package:material_ui/material_ui.dart';
import 'package:number_guessing_game/core/theme/app_theme.dart';
import 'package:number_guessing_game/viewmodels/game_view_model.dart';
import 'package:number_guessing_game/views/game_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Guess The Number',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: GameScreen(viewModel: GameViewModel()),
    );
  }
}
