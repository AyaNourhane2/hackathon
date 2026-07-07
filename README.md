# Hackathon App — squelette Flutter

Squelette de départ pour votre projet **BrainerX Hackathon – Mobcraft**,
basé sur les 2 maquettes de votre équipe (onboarding → login/signup →
home → list → profile → settings → help & support).

## Écrans inclus
- `onboarding_screen.dart` — 3 slides d'intro avec "Passer" / "Suivant"
- `login_screen.dart` / `signup_screen.dart`
- `home_shell.dart` — barre de navigation (Home / List / Profile)
- `home_screen.dart` — dashboard (stats + items récents)
- `list_screen.dart` — liste d'items avec statut (En attente / En cours / Terminé) + bouton **+** pour ajouter un item **avec photo**
- `item_detail_screen.dart` — détail d'un item, changer son statut/sa photo
- `profile_screen.dart` — photo de profil modifiable + menu
- `settings_screen.dart`, `help_support_screen.dart`

## Thème à deux styles
Dans `lib/theme/app_theme.dart`, changez :
```dart
static AppStyle current = AppStyle.darkPurple; // ou AppStyle.warmLight
```
pour basculer entre le style sombre/violet et le style clair/terracotta
observés sur les 2 maquettes de vos camarades. Vous pouvez aussi dupliquer
un des deux blocs de thème pour créer le style final de votre équipe.

## Démarrage sous Android Studio
1. Ouvrez Android Studio → **Open** → sélectionnez le dossier `hackathon_app`.
2. Assurez-vous d'avoir le plugin **Flutter** et **Dart** installés (Settings → Plugins).
3. Dans le terminal intégré :
   ```
   flutter pub get
   flutter run
   ```
4. Choisissez un émulateur ou un appareil physique en haut à droite, puis **Run**.

## Permissions caméra/galerie (image_picker)
Le bouton d'ajout de photo utilise le package `image_picker`. Ajoutez ces
permissions dans `android/app/src/main/AndroidManifest.xml` (avant la balise `<application>`) :
```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
```
Et vérifiez que `minSdkVersion` dans `android/app/build.gradle` est au moins `21`.

## Pour aller plus loin (idées pour le hackathon)
- Remplacer `AppData` (store en mémoire) par Firebase, Supabase ou votre propre API.
- Ajouter l'authentification réelle (Firebase Auth) dans `login_screen.dart` / `signup_screen.dart`.
- Uploader la photo ajoutée (`image_picker`) vers un stockage cloud (Firebase Storage).
- Personnaliser les couleurs/polices dans `app_theme.dart` pour matcher l'identité visuelle finale de l'équipe.
