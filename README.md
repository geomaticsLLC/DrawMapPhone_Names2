# DrawMapPhone2_Names

DrawMapWeb2_Names for phones and tablets: how popular a first name is, state by state, on a map of the US.
It has the same tools, laid out for fingers and a small screen.

- One row of buttons: **Names ▾**, **Full**, **+**, **−**, **◀ Prev**, **Next ▶**, **ID** and **Tools ▾** (on narrow phones Prev and Next show only their arrows). A menu's button is blue while one of its tools is on.
- **Names ▾** has **Name**, **Least popular**, **Most popular** and **Compare names**. After **Show**, or a tap on a
  name in a list, the map comes back with the name's figures and shades under it, then the trend chart.
  **◀ List** goes back to the list, and **End** takes the name off the map.
- **Names ▾** also has **Rising / Falling**, the names that gained or lost the most between the two years, and **Top name by
  state**, each state colored by its first name. Its **Year** list, its slider for the year and its color key are under the map; tap a state
  for its first five names, and zoom in to see more of the names. Then come **Birth year**, when the people with a name
  were born and about how old they are, and **Starts / Ends with**, the names that start or end with the letters you type.
  Its **Show** puts all of them on the map, added together; `Mar*` or `*lyn` can be typed in Name, Compare names and Birth year too.
  **New / Vanished** lists the names that are in the file for the first, or the last, time in the years chosen.
- The trend chart is kept low so the map stays large: its hint and **Clear**, **Save CSV…** and **Cancel** are on one
  line under it. The hint **Gap: under 5** means a year with fewer than 5 babies, which is not in the names file.
- The buttons are 32 pixels high, and the rows of the menus 38; the rows of the name lists are higher (40), for a finger.
- Drag with one finger to move the map; spread or pinch two fingers, or double-tap, to zoom.
- A tap on a state shows its MapTip and, when a name is on the map, puts the state in the chart or takes it off.
- **ID** shows the record of the line or polygon you tap; it stays on until you tap **ID** again.
- **Tools ▾** has MapTips, Bookmarks…, Layers in first order and the help.
- The legend starts folded on a phone: tap LEGEND to open it.
- The scale box shows feet to one inch of screen, or miles above 5,280 ft, for example `1" = 2.5 mi`.
- **Go to** in a list finds the first name that starts with the letters typed.

The settings and how the names are counted are described in the README of DrawMapWeb2_Names.

## What differs from the web version

- No mouse: figures show after a tap, not when resting on a state. A MapTip and the chart use the same tap.
- No keyboard shortcuts and no pan buttons; the windows cannot be moved or resized.
- On a phone the lists, Compare and Birth year cover the map. On a tablet the list is beside the map.
- **Open Folder…** needs a computer: phones cannot open folders.
- iPhone and iPad need iOS 16.4 or later.

## Data

This site has no map data of its own. `data/us/files.json` lists the files of DrawMapWeb2_Names
(`/DrawMapWeb2_Names/data/us/`), so both sites must be on the same address, and DrawMapWeb2_Names must stay
published. After its data changes, run `tools/make-manifest.ps1` here and publish. The settings file is this site's
own, `data/us/DrawMap_Names2.txt`: it has the same four layers as that of DrawMapWeb2_Names. Neither app draws the lakes, rivers
and small streams (`make-manifest.ps1` leaves their files out of the list). A change to the settings there must be made here too.
After a new names file, first run `tools/make-names-packed.ps1` in DrawMapWeb2_Names: it writes the compact copy
(`COMBINED-Sorted.txt.gz.namesz`, 9 MB) that this app reads instead of the 28 MB file. It holds the same figures. If it
is missing, or was made from another names file, the app reads the names file itself.

What is downloaded, in this order:

| What | Size | When |
|---|---|---|
| States | 1 MB | First. The map is then on the screen and every button works. |
| Counties, major roads | 13 MB | Next, one after another, the smallest first. They wait while the names are being read. |
| Names | 9 MB | The first time a names button is used. |

A layer that is turned off in the legend is not downloaded until it is turned on.

The files are kept in the browser (`js/keep.js`), so a later visit reads them from the phone. `data/us/files.json`, which
is always asked for again, has a hash of each file; a file whose hash has changed is downloaded again. The browser may
remove the kept files when the phone is short of room, and an iPhone's Safari removes them after about a week without a
visit; they are then downloaded again. Clearing the browser's data for the site removes them too.

## Publishing a new version

Run `tools/set-version.ps1` with the next number, then commit and push. `tools/devserver.ps1` serves the
page on this computer, with the data of the DrawMapWeb2_Names folder beside this one.
