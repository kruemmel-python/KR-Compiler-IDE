# KR Compiler IDE

> Eine plattformübergreifende IDE und Build-Pipeline für KR-Projekte mit **C++20, Rust, Go und Python**.

[![Release v4.3.2](https://img.shields.io/badge/Release-v4.3.2-2ea44f?logo=github)](https://github.com/kruemmel-python/KR-Compiler-Windows-x64-v4.3.1/releases/tag/v4.3.2)
[![Plattformen](https://img.shields.io/badge/Plattformen-Windows%20%7C%20Linux%20%7C%20Android-0d9488)](#plattformen-und-ziele)
[![Sprachen](https://img.shields.io/badge/KR-C%2B%2B20%20%7C%20Rust%20%7C%20Go%20%7C%20Python-7c3aed)](#was-ist-kr)

<p align="center">
  <img src="docs/images/kr-compiler-ide-startbildschirm.png" alt="KR Compiler IDE – Startbildschirm" width="820">
</p>

**KR Compiler IDE** verbindet mehrere native Sprachbereiche in einer `.kr`-Datei oder einem KR-Projekt. Die Pipeline analysiert die Bereiche, erzeugt die nötigen ABI-Brücken und übergibt den jeweiligen Anteil an die passende Toolchain. Damit bleibt die Entscheidung für C++20, Rust, Go oder Python beim Projekt – auch innerhalb desselben Builds.

## Aktueller Stand

| | |
| --- | --- |
| **Stabile Version** | [v4.3.2 – Downloads und Prüfsummen](https://github.com/kruemmel-python/KR-Compiler-Windows-x64-v4.3.1/releases/tag/v4.3.2) |
| **Ziele** | Windows x64, Linux x64 und Android ARM64 |
| **Oberflächen** | KR Compiler IDE, Android Studio, Visual Studio 2022 und Antigravity |
| **Projektformat** | `.kr` für Quellcode, optional `.krproject` für Metadaten |

## Was ist KR?

- **Eine gemeinsame Build-Pipeline:** KR segmentiert mehrsprachigen Quellcode, koordiniert Schnittstellen und ordnet Fehler dem richtigen Sprachbereich zu.
- **Native Toolchains statt Ersatzsprache:** C++20, Rust, Go und Python bleiben eigenständige Teile des Projekts; KR ersetzt ihre Compiler nicht.
- **Ein Projekt, mehrere Ziele:** Aus demselben Projekt entstehen Windows-Programme, Linux-Binaries oder Android-ARM64-APKs.
- **IDE-Integration:** Editor, Projekt-Explorer, Build-Konsole, Artefaktverwaltung und Erweiterungen für etablierte Entwicklungsumgebungen gehören zum Paket.

## Plattformen und Ziele

| Plattform | Ergebnis | Bereitstellung |
| --- | --- | --- |
| **Windows x64** | `.exe` | Portable KR Compiler IDE mit Laufzeit und Toolchain |
| **Linux x64** | ELF-Programm | Portable Linux-Ausgabe, in GitHub-taugliche Archivteile aufgeteilt |
| **Android ARM64** | Signierte APK / Native Libraries | Android-IDE und Android-Studio-Build-Adapter |

## Downloads und Installation

Alle Dateien gehören zum [Release v4.3.2](https://github.com/kruemmel-python/KR-Compiler-Windows-x64-v4.3.1/releases/tag/v4.3.2).

| Paket | Zweck |
| --- | --- |
| `KR-Compiler-Windows-x64-v4.3.2.zip` | Vollständige portable Windows-IDE mit Laufzeit und Toolchain |
| `KR-Compiler-Android-IDE-v4.3.2.apk` | Signierte Android-IDE für ARM64-Geräte |
| `KR-Compiler-Linux-x64-v4.3.2.tar.xz.part-000` bis `002` | Portable Linux-Ausgabe; vor dem Entpacken zusammensetzen |
| `KR-Unified-Language-AndroidStudio-Plugin-v4.3.2.zip` | Android-Studio-Plugin für *Install Plugin from Disk…* |
| `KR-Unified-Language-Visual-Studio-2022-v1.0.4.vsix` | Visual-Studio-2022-Erweiterung |
| `KR-Compile-IDE-Plugin-for-Antigravity-v1.0.1.zip` | Antigravity-Plugin für Prüfung, Build und Reparaturhinweise |
| `KR-Compiler-IDE-und-Plugins-Dokumentation-v4.3.2.zip` | Bebildertes Handbuch und Installationsdokumentation |

Die Release-Dateien enthalten Prüfsummen. Bei Linux erklärt `README-LINUX-REASSEMBLY-v4.3.2.txt` das Zusammensetzen der Archivteile.

### Android-Signierung

Die Android-IDE erzeugt für Runner-APKs beim ersten Einsatz eine eigene, nicht exportierbare RSA-Identität im **Android Keystore** des jeweiligen Geräts. Der IDE-Release-Schlüssel und die Schlüssel der erzeugten Runner sind damit getrennt; privates Signaturmaterial wird nicht als App-Asset ausgeliefert.

### Schnellstart unter Windows

1. `KR-Compiler-Windows-x64-v4.3.2.zip` herunterladen und z. B. nach `C:\KR-Compiler\KR-Compiler-Windows-x64-v4.3.2` entpacken.
2. `Start-KR-IDE.bat` starten – oder `Start-KR-IDE-Console.bat` für Diagnoseausgaben.
3. Über **Projekt → Neues Projekt erstellen** eine Vorlage anlegen oder einen bestehenden Ordner öffnen.
4. Zielplattform auswählen und mit **Build / F5** kompilieren.

Die Windows-Distribution enthält eine eigene Java-Laufzeit und Toolchain. Ein global installiertes JDK ist für die Verwendung nicht erforderlich.

```cmd
runtime\jdk\bin\java.exe -jar dist\KR-Compiler-IDE.jar
```

## Integrationen

### Android Studio

Die Erweiterung unterstützt den `.kr`-Dateityp, Syntaxhervorhebung, Diagnosen, ein Tool-Window und den Android-Build-Adapter.

1. In Android Studio **Settings → Plugins → ⚙ → Install Plugin from Disk…** öffnen.
2. `KR-Unified-Language-AndroidStudio-Plugin-v4.3.2.zip` auswählen.
3. Android Studio neu starten und im Tool-Window **KR Unified Language** den KR-Engine-Pfad wählen oder `KR_COMPILER_HOME` setzen.

### Visual Studio 2022

`KR-Unified-Language-Visual-Studio-2022-v1.0.4.vsix` installieren. Danach stehen Vorlagen für Konsolen- und GUI-Projekte sowie Syntaxhervorhebung, Live-Diagnosen und ein KR-Buildfenster bereit.

### Antigravity

Das Antigravity-Plugin ergänzt einen Agenten-Workflow für Prüfung, Build und gezielte Reparaturhinweise. Die Installationsschritte stehen im Paket unter `INSTALLATION.md`.

## Architektur

```text
.kr / .krproject
      │
      ▼
KR-Analyse · Sprachsegmentierung · ABI-Brücken · Fehlerzuordnung
      │
      ├── C++20 ──► native C++-Toolchain
      ├── Rust  ──► Cargo / rustc
      ├── Go    ──► Go-Compiler
      └── Python ─► AOT_NATIVE_CPP20_BRIDGE (plattformabhängig)
      │
      ▼
Windows EXE · Linux ELF · Android ARM64 APK
```

## Beispiele und Dokumentation

- [Vollständiges bebildertes Handbuch](docs/KR-Compiler-IDE-Handbuch.md)
- [KR Unified Language Guide](docs/KR_UNIFIED_LANGUAGE_GUIDE.md)
- [Android-Studio-Plugin-Dokumentation](DOKUMENTATION-Android-Studio-Plugin.md)
- [Android-Studio-Handbuch](KR_Android_Studio_Handbuch.md)
- [Vollständiges Android-Beispiel mit vier Sprachbereichen](examples/KR_ANDROID_STUDIO_4LANG_DEMO)
- [Änderungen in v4.3.2](RELEASE_NOTES-v4.3.2.md)

## Aus dem Quellcode bauen

Für einen lokalen Windows-Build genügt:

```cmd
build.bat
```

Das Skript erstellt `dist\KR-Compiler-IDE.jar`. Das Android-Studio-Plugin lässt sich zusätzlich mit `build-android-studio-plugin.ps1` erzeugen.

## Repository-Struktur

```text
src/                         KR-Kern und Windows-Oberfläche
android-studio-plugin/       Quellcode und Ressourcen des Android-Studio-Plugins
examples/                    Beispielprojekte
docs/                        Handbuch, Guides und Screenshots
components/                  Eingebundene Komponenten, darunter CC OpenCL
tests/                       Tests und Testressourcen
```

## Autor

Entwickelt von **Ralf Krümmel**. Für Releases, Prüfsummen und Installationshinweise bitte die verlinkten Paketdokumentationen verwenden.
