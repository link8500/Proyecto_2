import 'package:flutter/foundation.dart';

class HomeController extends ChangeNotifier {
  int selectedTab = 0;
  int selectedLot = 0;
  String activeRole = 'Beneficio';
  bool showRoutes = true;
  bool showResidueRisk = true;
  bool showVerifiedFarms = true;

  void selectTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  void selectLot(int index) {
    selectedLot = index;
    notifyListeners();
  }

  void setRole(String role) {
    activeRole = role;
    notifyListeners();
  }

  void setRoutesVisible(bool value) {
    showRoutes = value;
    notifyListeners();
  }

  void setResidueRiskVisible(bool value) {
    showResidueRisk = value;
    notifyListeners();
  }

  void setVerifiedFarmsVisible(bool value) {
    showVerifiedFarms = value;
    notifyListeners();
  }
}
