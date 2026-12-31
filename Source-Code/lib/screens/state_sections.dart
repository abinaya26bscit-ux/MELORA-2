import 'package:material_ui/material_ui.dart';

import '../services/regional_heritage_data.dart';
import 'regional_folk_screen.dart';
import 'regional_instruments_screen.dart';

// === ASSAM ===
class AssamFolkScreen extends StatelessWidget {
  const AssamFolkScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalFolkScreen(state: RegionalHeritageData.byId('assam'));
}

class AssamInstrumentsScreen extends StatelessWidget {
  const AssamInstrumentsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalInstrumentsScreen(state: RegionalHeritageData.byId('assam'));
}

// === WEST BENGAL ===
class WestBengalFolkScreen extends StatelessWidget {
  const WestBengalFolkScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalFolkScreen(state: RegionalHeritageData.byId('west_bengal'));
}

class WestBengalInstrumentsScreen extends StatelessWidget {
  const WestBengalInstrumentsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalInstrumentsScreen(state: RegionalHeritageData.byId('west_bengal'));
}

// === KARNATAKA ===
class KarnatakaFolkScreen extends StatelessWidget {
  const KarnatakaFolkScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalFolkScreen(state: RegionalHeritageData.byId('karnataka'));
}

class KarnatakaInstrumentsScreen extends StatelessWidget {
  const KarnatakaInstrumentsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalInstrumentsScreen(state: RegionalHeritageData.byId('karnataka'));
}

// === ANDHRA PRADESH ===
class AndhraPradeshFolkScreen extends StatelessWidget {
  const AndhraPradeshFolkScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalFolkScreen(state: RegionalHeritageData.byId('andhra_pradesh'));
}

class AndhraPradeshInstrumentsScreen extends StatelessWidget {
  const AndhraPradeshInstrumentsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalInstrumentsScreen(state: RegionalHeritageData.byId('andhra_pradesh'));
}

// === ODISHA ===
class OdishaFolkScreen extends StatelessWidget {
  const OdishaFolkScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalFolkScreen(state: RegionalHeritageData.byId('odisha'));
}

class OdishaInstrumentsScreen extends StatelessWidget {
  const OdishaInstrumentsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalInstrumentsScreen(state: RegionalHeritageData.byId('odisha'));
}

// === KASHMIR ===
class KashmirFolkScreen extends StatelessWidget {
  const KashmirFolkScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalFolkScreen(state: RegionalHeritageData.byId('kashmir'));
}

class KashmirInstrumentsScreen extends StatelessWidget {
  const KashmirInstrumentsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalInstrumentsScreen(state: RegionalHeritageData.byId('kashmir'));
}

// === HIMACHAL PRADESH ===
class HimachalPradeshFolkScreen extends StatelessWidget {
  const HimachalPradeshFolkScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalFolkScreen(state: RegionalHeritageData.byId('himachal_pradesh'));
}

class HimachalPradeshInstrumentsScreen extends StatelessWidget {
  const HimachalPradeshInstrumentsScreen({super.key});
  @override
  Widget build(BuildContext context) =>
      RegionalInstrumentsScreen(state: RegionalHeritageData.byId('himachal_pradesh'));
}
