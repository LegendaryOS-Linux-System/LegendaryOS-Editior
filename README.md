# LegendaryEdit

Edytor tekstu napisany **w 100% w H#** — interfejs na **bit.io gui** wołanym przez **hlib API**,
projekt opisany plikiem **Bit.hk**, układ i skróty inspirowane **VS Code** (pasek aktywności, zakładki, paleta poleceń,
panel dolny) oraz **Kate** (pasek menu, lista dokumentów).

![edytor](docs/screenshots/01-editor.png)

| Paleta poleceń (Ctrl+Shift+P) | Znajdź i zamień (Ctrl+H) |
|---|---|
| ![paleta](docs/screenshots/02-palette.png) | ![zamień](docs/screenshots/03-find-replace.png) |

| Inspektor archiwów `.hlib` | Wyszukiwanie w plikach, motyw Dracula |
|---|---|
| ![hlib](docs/screenshots/04-hlib.png) | ![szukaj](docs/screenshots/05-search-dracula.png) |

## Co potrafi

**Edycja:** wiele zakładek, undo/redo z grupowaniem, zaznaczanie (klawiatura, mysz, przeciąganie, podwójny/potrójny klik),
auto-wcięcia (także po `is`/`do`/`then`, `{ [ (`, `:`), autozamykanie nawiasów i cudzysłowów, cofanie wcięcia przy `end`/`}`,
komentarze (`Ctrl+/` — prefiks zależny od języka), duplikowanie/usuwanie/przenoszenie linii, wcięcia blokowe,
kontynuacja list w Markdown, `Ctrl+D` (następne wystąpienie), wykrywanie tabulatory/spacje, LF/CRLF, UTF-8 (kursor porusza się po znakach, nie bajtach).

**Wyszukiwanie:** znajdź/zamień w pliku (wielkość liter, całe słowa, licznik, podświetlenie wszystkich trafień),
wyszukiwanie w plikach projektu, szybkie otwieranie (`Ctrl+P`, dopasowanie rozmyte), przejdź do linii (`Ctrl+G`), dopasowanie nawiasów.

**Podświetlanie składni:** H#, HackerScript (`.hcs`), **Bit.hk**, Hacker Lang, Markdown, JSON, TOML/INI, YAML, Python, Rust,
C/C++, JS/TS, Shell, Lua, HTML/XML, CSS, Go, Java/C#. Stan wieloliniowy (komentarze blokowe, bloki kodu Markdown).

**Integracja z ekosystemem HackerOS:**
* panel **Bit / HLIB** (`Ctrl+Shift+H`): podsumowanie `Bit.hk` (pakiet, zależności), zadania Build / Run / Check / Test,
  lista archiwów `.hlib` w projekcie;
* **F5** = `bit run`, **Ctrl+Shift+B** = `bit build`, **F6** = `h# check`, **F7** = `h# test` — wyjście w panelu dolnym,
  zadanie działa w tle (UI nie blokuje się), `Shift+F5` przerywa;
* otwarcie pliku `.hlib` pokazuje jego `manifest.json` (z podświetleniem JSON) i listę plików archiwum (wymaga `zstd` i `tar`).

**Wygląd:** motywy Dark+, Light+, Monokai, Dracula, Nord (przełączane na żywo), zoom `Ctrl+=` / `Ctrl+-`,
menu kontekstowe (prawy przycisk), pasek stanu (Ln/Col, wcięcia, kodowanie, EOL, język, motyw), sesja zapamiętywana między uruchomieniami,
kopie awaryjne niezapisanych plików w `~/.config/legendaryedit/recovery/`.

**Duże pliki:** wirtualizacja linii i poziome przewijanie — plik 4,7 MB / 120 000 linii otwiera się natychmiast.

## Szybki start

```bash
./run.sh                       # gotowy plik bin/legendaryedit (Linux x86_64, X11 lub Wayland)
./run.sh samples/demo-project  # otwórz katalog
./run.sh plik.h# inny.txt      # otwórz pliki
./install.sh                   # opcjonalnie: ~/.local/bin + wpis w menu aplikacji
```

## Budowanie

```bash
./build.sh            # release: h# + gotowy hlibs/gui.hlib (nie potrzeba Rusta)
./build.sh debug
./build.sh --bit      # przez bit: bit build --release (buduje gui z libs/gui; wymaga Rusta >= 1.86)
```
Wymagania: kompilator `h#` ≥ 1.1 z biblioteką standardową (`/usr/lib/HackerOS/H#/std`), `g++`.
Cel `linux-x86_64-gnu` wymaga `clang`/`clang++` w PATH — na systemach z samym gcc `build.sh` podstawia nakładki (`tools/clang-wrapper.sh`).
Do inspekcji `.hlib`: `zstd` i `tar`.

## Skróty klawiszowe

| Plik | | Edycja | |
|---|---|---|---|
| `Ctrl+N` / `Ctrl+O` | nowy / otwórz plik | `Ctrl+Z` / `Ctrl+Y` | cofnij / ponów |
| `Ctrl+Shift+O` | otwórz katalog | `Ctrl+X` `C` `V` `A` | wytnij, kopiuj, wklej, zaznacz wszystko |
| `Ctrl+S` / `Ctrl+Shift+S` | zapisz / zapisz jako | `Ctrl+L` / `Ctrl+D` | zaznacz linię / następne wystąpienie |
| `Ctrl+W` | zamknij zakładkę | `Ctrl+Shift+D` / `Ctrl+Shift+K` | duplikuj / usuń linię |
| `Ctrl+PageUp/Down` | poprzednia/następna zakładka | `Alt+↑` / `Alt+↓` | przenieś linię |
| `Ctrl+Q` | wyjście | `Ctrl+/` | komentarz |
| **Szukanie** | | `Ctrl+]` / `Ctrl+[` , `Tab` / `Shift+Tab` | wcięcie / cofnięcie |
| `Ctrl+F` / `Ctrl+H` | znajdź / zamień | `Ctrl+Enter` / `Ctrl+Shift+Enter` | nowa linia pod / nad |
| `F3` / `Shift+F3` | następne / poprzednie | **Widok** | |
| `Ctrl+Shift+F` | szukaj w plikach | `Ctrl+Shift+P` | paleta poleceń |
| `Ctrl+P` | otwórz plik z projektu | `Ctrl+B` / `Ctrl+J` | panel boczny / dolny |
| `Ctrl+G` | przejdź do linii | `Ctrl+Shift+E` / `Ctrl+Shift+H` | Eksplorator / Bit-HLIB |
| **Narzędzia** | | `Ctrl+=` `-` `0` | zoom |
| `F5` `Ctrl+Shift+B` `F6` `F7` `Shift+F5` | run, build, check, test, stop | | |

Pełna lista: paleta poleceń albo *Help → Keyboard Shortcuts*.

## Architektura (`src/`)

| Moduł | Rola |
|---|---|
| `main.h#` | pętla zdarzeń gui, mapowanie myszy → kolumny, przewijanie, schowek, sesja, tryb skryptowy do testów |
| `view.h#` | widok: opis UI jako drzewo `Node` (menu, aktywność, panele, zakładki, edytor, paleta, status) |
| `node.h#` | **jedyne miejsce wołające gui**: `Node` → `realize()` → `Element`, z natychmiastowym zwalnianiem uchwytów hlib |
| `ed.h#` | stan aplikacji, polecenia, pliki, eksplorator, paleta, zadania, klawisze (bez zależności od GUI — w pełni testowalny) |
| `doc.h#` `edit.h#` | dokument (linie, kursor, zaznaczenie, historia) i komendy edycji |
| `syntax.h#` `search.h#` | podświetlanie i wyszukiwanie/fuzzy/nawiasy/grep |
| `lineinput.h#` `skin.h#` `utf.h#` | pole jednoliniowe, motywy + CSS, narzędzia UTF-8 |

Przepływ: `App_frame1(app, ui)` → komunikaty (`key`, `rclick`, `ln:N`, id przycisków) → `ed::on_key` / `ed::on_msg` →
zmiana stanu → `view::build` → `node::realize` → nowe `Element` dla następnej klatki. Edytor nie używa `text_input` z gui:
własny model wiersza (`lineinput`) daje pełną kontrolę nad Up/Down/Enter/Esc.

Zmiany wprowadzone w samej bibliotece `gui`: [docs/GUI-EXTENSIONS.md](docs/GUI-EXTENSIONS.md).

## Testy

```bash
./tests/run_all.sh     # 43 testy jednostkowe (h# test): utf, doc, edit, syntax, search, lineinput, skin, ed
./tests/smoke.sh       # edytor w trybie headless → zrzut ekranu
bit x test             # to samo przez [commands] w Bit.hk (bit x smoke = test dymny)
```
Tryb skryptowy (do własnych testów UI): `GUI_BACKEND=headless LEGENDARY_SCRIPT="key:f:f:2;text:fn;shot:/tmp/x.png;quit" ./bin/legendaryedit plik`
(akcje: `key:<nazwa>:<tekst>:<mods>`, `text:`, `ptr:x:y`, `rptr:x:y`, `up:`, `move:`, `wheel:`, `shot:<png>`, `quit`; mods: Shift=1, Ctrl=2, Alt=4).

## Co zweryfikowano, a co nie

* 43 testy jednostkowe logiki (wszystkie przechodzą).
* Interfejs sprawdzony w trybie headless (zrzuty ekranu) **oraz na prawdziwym backendzie X11** (Xvfb + xdotool: klik, wpisywanie,
  przeciąganie myszą, schowek systemowy, skróty, paleta).
* **Nie** sprawdzono: backendu Wayland, systemu z wieloma monitorami/HiDPI, pełnego `bit build` z kompilacją `gui` z `libs/gui`
  (wymaga Rusta i dłużej trwa — na maszynie testowej zbudowano `gui.hlib` ręcznie przez `hackerc hlib build`).

## Znane ograniczenia

* Biblioteka `gui` ma tylko czcionkę Inter (proporcjonalną): wcięcia są liczone w stałej szerokości, reszta linii jest mierzona
  rzeczywistą szerokością znaków; kolumny w tekście nie wyrównują się jak w czcionce monospace.
* Brak zawijania wierszy, wielu kursorów, minimapy, podziału edytora, śledzenia zmian plików na dysku, kodowań innych niż UTF-8.
* Kursor myszą ustawiany jest z dokładnością do znaku, ale przewijanie poziome kółkiem/gestem nie jest obsługiwane
  (kursor i `Home`/`End` przewijają automatycznie).
* Zamykanie: zamknięcie okna przyciskiem „X” nie pyta o niezapisane zmiany (zapisuje kopię awaryjną); `Ctrl+Q` ostrzega.

## Licencja

Kod edytora: GPL-3.0 (plik `LICENSE`). Dołączona biblioteka `libs/gui`: licencja MIT autorów bit.io gui.
