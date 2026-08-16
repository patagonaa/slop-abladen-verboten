# slop-abladen-verboten
Abwandlung des Verkehrszeichen VZ 2502 "Müll und Schutt abladen verboten": "KI-Müll und Slop abladen verboten"

![Bild eines Verkehrs-Zusatzschildes mit dem Text "KI-Müll und Slop abladen verboten"](./Schild.png)

[![CC BY-NC-SA 4.0][cc-by-nc-sa-image]][cc-by-nc-sa]

[cc-by-nc-sa]: http://creativecommons.org/licenses/by-nc-sa/4.0/
[cc-by-nc-sa-image]: https://licensebuttons.net/l/by-nc-sa/4.0/88x31.png

## Schild 3D-drucken
- Schild.stl im Slicer öffnen
- Entsprechend skalieren (nur in X- und Y-Richtung)
- Bei dem Layer wo der Text anfängt Filamentwechsel einbauen

## Schild 2D-drucken / plotten
- Schild.svg nach Belieben anpassen
- drucken/plotten

## Schild ändern

- halbwegs aktuelle OpenSCAD nightly installieren
- Repo klonen
- Fonts runterladen (z.B. von https://en.bestfonts.pro/font/din-1451) und ins Repo kopieren
- Text in line1/line2 anpassen, ggf. (bei wenig Text) auf Mittelschrift bzw. einzeilig umbauen
- Für 2D:
    - `2D / SVG` einkommentieren, `3D / STL` auskommentieren
    - Render
    - Export -> Export as SVG -> Stroke outline aus, Fill Geometry an -> OK
- Für 3D:
    - `3D / STL` einkommentieren, `2D / SVG` auskommentieren
    - Render
    - Export -> Export as STL
    - Im Slicer bei dem Layer wo der Text anfängt Filamentwechsel einbauen
