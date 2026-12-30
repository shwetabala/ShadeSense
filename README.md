# ShadeSense

ShadeSense is an iOS heat-safety app designed for San José. It answers three questions on a hot day: how dangerous is the heat right now, when is it safest to be outside, and where can I go to cool down?

## Features

- **Heat:** shows the current heat level, safety advice, tonight's low, and the next 24 hours.
- **OptimalTemp:** finds the safest window to be outdoors for each of the next three days.
- **Chill:** maps cooling centers, community centers, and libraries in San José, sorted by distance from downtown, with directions in Apple Maps.

Dubai is included only as an example of higher heat levels.

## How It Works

### Heat levels

The app starts with the hourly feels-like temperature. When the UV index is 8 or higher, it adds 10°F for direct sun. The adjusted temperature sets the level:

| Level | Adjusted temperature |
| --- | --- |
| Safe | Below 80°F |
| Caution | 80°F to below 90°F |
| Danger | 90°F to below 103°F |
| Extreme | 103°F and above |

### Safest window

`OptimalTemp.swift` uses a sliding window with a minimax objective. For each day, it slides a window of the chosen length between 5 AM and 9 PM, finds the highest adjusted temperature in each position, and picks the window with the lowest peak.

## Project Structure

| Folder | Contents |
| --- | --- |
| `Models` | Forecast, heat level, city, and cool spot data |
| `Logic` | The safest-window algorithm |
| `Services` | Loads the forecast and the cooling center list |
| `Views` | The three tabs and the heat badge |
| `Resources` | Cooling center locations (JSON) |
| `ShadeSense` | App entry point and tab layout |

## Running the App

1. Clone this repository and open `ShadeSense.xcodeproj` in Xcode. The project targets iOS 27.
2. Choose an iPhone simulator and click Run.

No API key is needed. To run it on your own iPhone, choose your team under Signing & Capabilities.

## Built With

Swift, SwiftUI, MapKit, CoreLocation, and the [Open-Meteo](https://open-meteo.com) API

## About This Project

This is an individual project. I wrote the data models, weather service, OptimalTemp algorithm, and all three screens. Claude and ChatGPT helped me learn Swift, debug, and review my code. Claude also suggested the sliding-window approach and heat-level thresholds, and wrote the safety advice and a few small pieces of code.

## Limitations

Forecasts cover areas several kilometers wide, so they do not show how heat changes from block to block. ShadeSense gives general guidance and is not medical advice. Check a cooling center's hours before you go.
