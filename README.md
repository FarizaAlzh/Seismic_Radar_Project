# Seismic Radar

An iOS app that shows recent earthquakes from the official USGS feed and tells you how far each one is from Almaty.

Individual project - [@FarizaAlzh](https://github.com/FarizaAlzh)

**Course:** iOS Development, final project

**Stack:** Swift, UIKit, Storyboard, Auto Layout, URLSession, Codable, MapKit, Swift Package Manager

---

## Screenshots

| List | Loading | Error | Empty |
|:---:|:---:|:---:|:---:|
| <img src="Screenshots/01-list.png" width="200"> | <img src="Screenshots/02-loading.png" width="200"> | <img src="Screenshots/03-error.png" width="200"> | <img src="Screenshots/04-empty.png" width="200"> |

| Detail | Filter | Launch screen | App icon |
|:---:|:---:|:---:|:---:|
| <img src="Screenshots/05-detail.png" width="200"> | <img src="Screenshots/06-filter.png" width="200"> | <img src="Screenshots/07-launch.png" width="200"> | <img src="Screenshots/08-icon.png" width="200"> |

---

## Features

- **Earthquake list** loaded from the USGS API, shown in a table with a custom cell: magnitude circle (colour by strength), place, time ago, depth
- **Sorting** by magnitude or time — sent to the server as `orderby`
- **Summary line** above the list: number of events, strongest magnitude, how many had a tsunami
- **Filter screen** (modal): period (hour / day / week / month), minimum magnitude slider, "Reviewed only" switch. Returns the new filter to the list through a custom delegate
- **Detail screen** (push): map with a pin, magnitude, place, date, depth, **distance to Almaty**, tsunami, review status, button to open the event page on the USGS website
- **States:** loading, error with Retry, empty result with an animation
- **Pull to refresh**

---

## API

**USGS Earthquake Catalog (FDSN Event Web Service)**
Documentation: https://earthquake.usgs.gov/fdsnws/event/1/

No API key is needed.

Base URL:
```
https://earthquake.usgs.gov/fdsnws/event/1/query
```

Query parameters used by the app:

| Parameter | Source in the app | Example |
|---|---|---|
| `format` | always | `geojson` |
| `starttime` | now minus the selected period | `2026-12-11T10:00:00Z` |
| `minmagnitude` | filter slider | `4.5` |
| `orderby` | Magnitude / Time segment | `time` |
| `limit` | constant | `50` |
| `reviewstatus` | added only when "Reviewed only" is on | `reviewed` |

Example request:
```
https://earthquake.usgs.gov/fdsnws/event/1/query?format=geojson&minmagnitude=4.5&orderby=time&limit=50
```

---

## Swift Packages

| Package | Why |
|---|---|
| [Lottie](https://github.com/airbnb/lottie-spm) | Used for the animation on the empty state. I chose it because it plays small JSON animations that look sharp on any screen. |

---

## Project structure

```
Seismic Radar/
├── Models/
│   ├── Earthquake.swift        Codable models that mirror the GeoJSON response
│   ├── QuakeFilter.swift       current filter settings (struct)
│   └── Enums.swift             SortOrder, Period, LoadState, MagnitudeLevel
├── Services/
│   └── APIService.swift        builds the URL, loads with URLSession, decodes with Codable
├── Extensions/
│   ├── Earthquake+Display.swift  computed properties for the UI (time ago, depth, distance to Almaty)
│   ├── Double+Format.swift       shared number formatting
│   └── QuakeStats.swift          summary line above the list
├── Views/
│   └── QuakeCell.swift         custom table view cell
└── Controllers/
    ├── QuakeListViewController.swift
    ├── QuakeDetailViewController.swift
    └── FilterViewController.swift   + FilterViewControllerDelegate
```

**Data flow**
1. The list owns a `QuakeFilter` and calls `APIService.fetchEarthquakes(filter:completion:)`
2. `APIService` builds the URL with `URLComponents`, loads it with `URLSession`, decodes with `JSONDecoder` and returns a `Result` on the main thread
3. The list renders one of the `LoadState` cases: loading, loaded, empty, error
4. Tapping a row passes the `Earthquake` forward to the detail screen in `prepare(for:sender:)`
5. The filter screen gets a copy of the current filter and sends the new one back through `FilterViewControllerDelegate.didApply(filter:)`; the delegate is `weak` to avoid a retain cycle

---

## How to run

1. Clone the repository
   ```bash
   git clone https://github.com/FarizaAlzh/SeismicRadar.git
   ```
2. Open `Seismic Radar.xcodeproj` in Xcode
3. Wait until Xcode resolves the Lottie package (first open only)
4. Choose an iPhone simulator and press **Run** (Cmd + R)

Requires an internet connection to load earthquakes.

---

## Credits

- Earthquake data: [U.S. Geological Survey](https://earthquake.usgs.gov/)
- Empty state animation: [LottieFiles](https://lottiefiles.com/)
