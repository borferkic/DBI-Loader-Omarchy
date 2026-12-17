<div align="center">
  <img width="96" height="96" alt="DBI Loader Omarchy icon" src="docs/images/icon-256.png" />

  <h1>DBI Loader Omarchy</h1>

  <a href="https://github.com/borferkic/DBI-Loader-Omarchy/releases/latest"><img src="https://img.shields.io/github/v/release/borferkic/DBI-Loader-Omarchy?style=flat-square&color=2ea44f" alt="Latest release" /></a>
  <a href="https://github.com/borferkic/DBI-Loader-Omarchy/releases"><img src="https://img.shields.io/github/downloads/borferkic/DBI-Loader-Omarchy/total?style=flat-square&color=555" alt="Downloads" /></a>
  <img src="https://img.shields.io/badge/Platform-Omarchy%20%2F%20Arch%20Linux-1793D1?style=flat-square&logo=archlinux&logoColor=white" alt="Platform: Omarchy / Arch Linux" />
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-blue?style=flat-square" alt="License: MIT" /></a>
  <br />
  <a href="https://paypal.me/borissdk"><img src="https://img.shields.io/badge/Donate-PayPal-00457C?style=flat-square&logo=paypal&logoColor=white" alt="Donate with PayPal" /></a>
  <a href="https://patreon.com/borissdk"><img src="https://img.shields.io/badge/Support-Patreon-F96854?style=flat-square&logo=patreon&logoColor=white" alt="Support on Patreon" /></a>

  <p><a href="#english">English</a> | <a href="#espanol">Español</a></p>
</div>

<a id="english"></a>

**A desktop app for Omarchy that sends games from your PC to a Nintendo Switch running DBI over USB, and shows what is already installed on the console.**

Latest release: `1.2.2`.

<div align="center">
  <img width="520" alt="Main window with games grouped by title, install status marks and the Switch connection card" src="docs/images/main-window-en.png" />
</div>

---

## Features

- **USB installs with DBI**
  - Works with DBI's `Install title from DBIbackend` mode, using the same USB protocol as the `dbibackend` script that ships with DBI.
  - Sends `.nsp`, `.nsz`, `.xci` and `.xcz` files; you pick what to install on the Switch.
  - Progress bar per file, `Start server` / `Stop`, and automatic reconnection when the cable is unplugged.
- **Game list**
  - `Add folder` scans every subfolder; files can also be dragged into the window.
  - Files are grouped by game using the Title ID in the file name: base, updates and DLC open under each game.
  - Updates show the readable version and the build number together, for example `v1.0.6 [v393216]`.
  - A start folder (`☰` → `Start folder…`) is scanned every time the app opens.
  - `Rename` (✎) sets your own name for a game; files on disk are not touched.
- **What is on the console**
  - With DBI in MTP mode, the app reads `Installed games` and stores the list, so the marks stay visible in DBIbackend mode.
  - Two tabs in the title bar: **My PC** (your files) and **Switch** (everything installed on the console, marked `💾 also on PC` when you have the files).
  - My PC filters: `All`, `Not installed`, `Updates`, `Online`. Switch filters: `All`, `Only on Switch`, `Also on PC`, `Online`, plus ⟳ to read the console and the start folder again. Search in both.
  - Marks per game: ✓ up to date, ↑ newer update or missing DLC, ○ not installed. The status column shows the version on top and the state below.
  - Removing a game from the list asks first; files are never deleted.
- **Send and extract (DBI in MTP mode)**
  - ⇧ sends a game (only the files that are not installed) or a single file to `SD Card install`, and DBI installs it. It shows as installed as soon as the copy ends.
  - ⇩ copies an installed game (base, update and DLC) from the console to your start folder, and adds it to the list.
  - Progress bar with the game name, type and percentage, and a cancel button.
- **Batch Tools** (`☰` → `Batch Tools`)
  - Backs up every game installed on the Switch (base, updates and DLC) to a folder you choose, one folder per game.
  - Shows the size and free space before starting and skips games you already have in that folder (same Title ID and version, whatever the file is called), so running it again only copies what is new.
- **Update check (read only)**
  - Once a day the app downloads the public version list from [blawar/titledb](https://github.com/blawar/titledb) and marks with 🌐 the games that have a newer update than the installed one and the one in your folder, with its release date.
  - It only reports versions; it does not download any update.
- **Switch connection card**
  - Shows whether the Switch is connected and in which mode (DBIbackend, MTP or home menu), its serial number and the USB speed.
  - In MTP mode it shows free space on the SD card and the internal memory (NAND).
- **Omarchy look**
  - GTK4 + libadwaita, native Wayland.
  - Colors and font follow the active Omarchy theme and change live when you switch themes.
  - English and Spanish (`☰` → `Language`).

## Screenshots

**Console views**

| Games only on the console | Switch in MTP mode with free space |
|---|---|
| ![Switch filter listing games installed on the console that are not in the folder](docs/images/filter-switch-en.png) | ![Connection card in MTP mode with SD and NAND free space bars](docs/images/device-card-mtp-en.png) |

**Rename a game**

![Rename dialog with the automatic name and Save, Use automatic and Cancel buttons](docs/images/rename-dialog-en.png)

## Quick start

1. Install the dependencies and the USB rules:
   ```bash
   sudo pacman -S --needed python-gobject gtk4 libadwaita python-pyusb
   yay -S nx-udev
   ```
2. Clone the repository and run the installer:
   ```bash
   git clone https://github.com/borferkic/DBI-Loader-Omarchy.git
   cd DBI-Loader-Omarchy
   ./install.sh
   ```
3. Open **DBI Loader** from the app launcher, add your games and press `Start server`.
4. On the Switch, open DBI, choose `Install title from DBIbackend` and pick the files to install.

> [!IMPORTANT]
> The Switch must be running DBI. Without the `nx-udev` rules the USB connection needs root; reconnect the Switch after installing them.

> [!NOTE]
> If the connection keeps dropping, use a USB 2.0 port. With `usb30_force_enabled` in Atmosphère, some USB 3/USB4 controllers disconnect the Switch every few seconds.

## Requirements

- Omarchy or another Arch Linux desktop with Wayland (Hyprland tested).
- Python 3.11 or newer, GTK 4, libadwaita 1.5 or newer, PyGObject and PyUSB.
- `nx-udev` for USB access without root.
- A Nintendo Switch with DBI and a USB cable.

## How it works

```text
┌────────────────────┐    USB (DBI0 protocol)    ┌──────────────────────┐
│  DBI Loader (PC)   │ ◄───────────────────────► │  DBI on the Switch   │
│  list + server     │   list / file ranges      │  DBIbackend mode     │
└─────────┬──────────┘                           └──────────────────────┘
          │ reads
          ▼
┌────────────────────┐    gvfs MTP               ┌──────────────────────┐
│  Installed list    │ ◄──────────────────────── │  DBI in MTP mode     │
│  (config.json)     │   "Installed games"       │  (Run MTP responder) │
└─────────┬──────────┘                           └──────────────────────┘
          │ compares
          ▼
┌────────────────────┐    HTTPS, once a day
│  titledb versions  │ ◄──── raw.githubusercontent.com/blawar/titledb
│  (cache)           │
└────────────────────┘
```

In DBIbackend mode, DBI asks the PC for the file list and then for byte ranges of the file being installed; the app answers from your disk. In MTP mode, the app reads the `Installed games` folder that DBI exposes, takes the Title ID and version from each name and stores them. The list is compared with your files and with the titledb version list to set the marks.

## Privacy and safety

- **Nothing is deleted on the console:** the app only sends the files you choose, reads the installed list and copies games when you press extract. It never deletes or changes anything on the Switch.
- **No telemetry:** the only network connection downloads `versions.json` from titledb once a day.
- **Local data only:** settings, start folder, custom names and the installed list are in `~/.config/dbi-loader/config.json`; the version list is in `~/.cache/dbi-loader/`.

## Build and run

There is nothing to compile. Run it straight from the repository:

```bash
/usr/bin/python3 dbi-loader
```

Or install it for your user (`./install.sh`) and remove it with:

```bash
./install.sh --remove
```

## Project structure

```text
DBI-Loader-Omarchy/
├── dbi-loader          # the app (Python, GTK4 + libadwaita)
├── install.sh          # per-user installer and uninstaller
├── icons/              # app icon and symbolic icon (SVG)
└── docs/images/        # icon and README screenshots
```

## License and contributing

MIT, see [LICENSE](LICENSE). Issues and pull requests are welcome.

DBI Loader Omarchy is not affiliated with Nintendo or with the DBI developers. Nintendo Switch is a trademark of Nintendo. Version data comes from [blawar/titledb](https://github.com/blawar/titledb).

## Support the project

If DBI Loader Omarchy is useful to you, you can support it on [PayPal](https://paypal.me/borissdk) or [Patreon](https://patreon.com/borissdk). Thank you.

<a href="https://paypal.me/borissdk"><img src="https://img.shields.io/badge/Donate-PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white" alt="Donate with PayPal" /></a>
<a href="https://patreon.com/borissdk"><img src="https://img.shields.io/badge/Support-Patreon-F96854?style=for-the-badge&logo=patreon&logoColor=white" alt="Support on Patreon" /></a>

---

<a id="espanol"></a>

## Español

**Una app de escritorio para Omarchy que envía juegos desde tu PC a un Nintendo Switch con DBI por USB y muestra lo que ya está instalado en la consola.**

Última versión: `1.2.2`.

<div align="center">
  <img width="520" alt="Ventana principal con los juegos agrupados por título, marcas de instalación y la tarjeta de conexión del Switch" src="docs/images/main-window-es.png" />
</div>

### Funcionalidades

- **Instalación por USB con DBI**
  - Funciona con el modo `Install title from DBIbackend` de DBI, con el mismo protocolo USB que el script `dbibackend` que viene con DBI.
  - Envía archivos `.nsp`, `.nsz`, `.xci` y `.xcz`; en el Switch eliges qué instalar.
  - Barra de progreso por archivo, `Iniciar servidor` / `Detener` y reconexión automática si se desconecta el cable.
- **Lista de juegos**
  - `Agregar carpeta` busca en todas las subcarpetas; también se pueden arrastrar archivos a la ventana.
  - Los archivos se agrupan por juego según el Title ID del nombre: el base, los updates y los DLC se despliegan dentro de cada juego.
  - Los updates muestran juntas la versión legible y la compilación, por ejemplo `v1.0.6 [v393216]`.
  - Una carpeta de inicio (`☰` → `Carpeta de inicio…`) se escanea cada vez que se abre la app.
  - `Renombrar` (✎) pone el nombre que quieras a un juego; no cambia nada en el disco.
- **Lo que hay en la consola**
  - Con DBI en modo MTP, la app lee `Installed games` y guarda la lista, así que las marcas se siguen viendo en modo DBIbackend.
  - Dos pestañas en la barra de título: **Mi PC** (tus archivos) y **Switch** (todo lo instalado en la consola, con `💾 también en PC` cuando tienes los archivos).
  - Filtros de Mi PC: `Todos`, `No instalados`, `Updates`, `En línea`. Filtros de Switch: `Todos`, `Solo en Switch`, `También en PC`, `En línea`, más ⟳ para volver a leer la consola y la carpeta de inicio. Búsqueda en las dos.
  - Marcas por juego: ✓ al día, ↑ update más nuevo o DLC que falta, ○ no instalado. La columna de estado muestra la versión arriba y el estado abajo.
  - Quitar un juego de la lista pide confirmación; nunca se borran archivos.
- **Enviar y extraer (DBI en modo MTP)**
  - ⇧ envía un juego (solo los archivos que no están instalados) o un archivo suelto a `SD Card install`, y DBI lo instala. Sale como instalado en cuanto termina la copia.
  - ⇩ copia un juego instalado (base, update y DLC) de la consola a tu carpeta de inicio y lo agrega a la lista.
  - Barra de progreso con el nombre del juego, el tipo y el porcentaje, y botón para cancelar.
- **Batch Tools** (`☰` → `Batch Tools`)
  - Respalda todos los juegos instalados en la Switch (base, updates y DLC) en la carpeta que elijas, una carpeta por juego.
  - Antes de empezar muestra el tamaño y el espacio libre, y salta los juegos que ya tienes en esa carpeta (mismo Title ID y versión, se llame como se llame el archivo), así que al repetirlo solo copia lo nuevo.
- **Revisión de updates (solo lectura)**
  - Una vez al día la app descarga la lista pública de versiones de [blawar/titledb](https://github.com/blawar/titledb) y marca con 🌐 los juegos que tienen un update más nuevo que el instalado y que el de tu carpeta, con su fecha de salida.
  - Solo informa las versiones; no descarga ningún update.
- **Tarjeta de conexión del Switch**
  - Muestra si el Switch está conectado y en qué modo (DBIbackend, MTP o menú), su número de serie y la velocidad del USB.
  - En modo MTP muestra el espacio libre de la SD y de la memoria interna (NAND).
- **Aspecto Omarchy**
  - GTK4 + libadwaita, Wayland nativo.
  - Los colores y la fuente siguen el tema activo de Omarchy y cambian en vivo al cambiar de tema.
  - Inglés y español (`☰` → `Idioma`).

### Capturas

**Vistas de la consola**

| Juegos solo en la consola | Switch en modo MTP con espacio libre |
|---|---|
| ![Filtro Switch con los juegos instalados en la consola que no están en la carpeta](docs/images/filter-switch-es.png) | ![Tarjeta de conexión en modo MTP con barras de espacio libre de la SD y la NAND](docs/images/device-card-mtp-es.png) |

**Renombrar un juego**

![Diálogo de renombrar con el nombre automático y los botones Guardar, Usar automático y Cancelar](docs/images/rename-dialog-es.png)

### Inicio rápido

1. Instala las dependencias y las reglas USB:
   ```bash
   sudo pacman -S --needed python-gobject gtk4 libadwaita python-pyusb
   yay -S nx-udev
   ```
2. Clona el repositorio y ejecuta el instalador:
   ```bash
   git clone https://github.com/borferkic/DBI-Loader-Omarchy.git
   cd DBI-Loader-Omarchy
   ./install.sh
   ```
3. Abre **DBI Loader** desde el lanzador de apps, agrega tus juegos y pulsa `Iniciar servidor`.
4. En el Switch, abre DBI, elige `Install title from DBIbackend` y selecciona los archivos que quieres instalar.

> [!IMPORTANT]
> El Switch debe tener DBI. Sin las reglas de `nx-udev`, la conexión USB necesita root; vuelve a conectar el Switch después de instalarlas.

> [!NOTE]
> Si la conexión se corta una y otra vez, usa un puerto USB 2.0. Con `usb30_force_enabled` activado en Atmosphère, algunos controladores USB 3/USB4 desconectan el Switch cada pocos segundos.

### Requisitos

- Omarchy u otro escritorio Arch Linux con Wayland (probado en Hyprland).
- Python 3.11 o más nuevo, GTK 4, libadwaita 1.5 o más nuevo, PyGObject y PyUSB.
- `nx-udev` para usar el USB sin root.
- Un Nintendo Switch con DBI y un cable USB.

### Privacidad y seguridad

- **No borra nada en la consola:** la app solo envía los archivos que eliges, lee la lista de instalados y copia juegos cuando pulsas extraer. Nunca borra ni cambia nada en el Switch.
- **Sin telemetría:** la única conexión de red descarga `versions.json` de titledb una vez al día.
- **Datos solo locales:** la configuración, la carpeta de inicio, los nombres propios y la lista de instalados están en `~/.config/dbi-loader/config.json`; la lista de versiones, en `~/.cache/dbi-loader/`.

### Compilar y ejecutar

No hay nada que compilar. Se ejecuta directamente desde el repositorio:

```bash
/usr/bin/python3 dbi-loader
```

O instálala para tu usuario (`./install.sh`) y quítala con:

```bash
./install.sh --remove
```

### Licencia y contribuciones

MIT, ver [LICENSE](LICENSE). Los issues y pull requests son bienvenidos.

DBI Loader Omarchy no está afiliado a Nintendo ni a los desarrolladores de DBI. Nintendo Switch es una marca de Nintendo. Los datos de versiones vienen de [blawar/titledb](https://github.com/blawar/titledb).

### Apoya el proyecto

Si DBI Loader Omarchy te sirve, puedes apoyarlo en [PayPal](https://paypal.me/borissdk) o [Patreon](https://patreon.com/borissdk). Gracias.

<a href="https://paypal.me/borissdk"><img src="https://img.shields.io/badge/Donar-PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white" alt="Donar con PayPal" /></a>
<a href="https://patreon.com/borissdk"><img src="https://img.shields.io/badge/Apoyar-Patreon-F96854?style=for-the-badge&logo=patreon&logoColor=white" alt="Apoyar en Patreon" /></a>
