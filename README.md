# Roc Weather App

A simple command-line weather application written in Roc that fetches current weather data for any city using the Open-Meteo API.

## Features

- 🌤️ Get current weather for any city worldwide
- 🌡️ Temperature in Celsius
- 💧 Humidity percentage
- 💨 Wind speed in km/h
- ⏲️ Atmospheric pressure
- 📝 Weather conditions description
- 🌍 **No API key required!**
- 🚀 Simple one-command usage

## Prerequisites

1. **Roc Language**: Install Roc from [roc-lang.org](https://roc-lang.org)
2. **Internet Connection**: Required to fetch weather data

## Setup

1. Clone or download this project
2. Navigate to the project directory
3. That's it! No API keys, registration, or configuration needed.

## Usage

Run the weather app with a city name:

```bash
roc main.roc "London"
```

```bash
roc main.roc "New York"
```

```bash
roc main.roc "Tokyo"
```

```bash
roc main.roc "Paris, France"
```

## Example Output

```
🌤️  Weather Information
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📍 Location: London
🌡️  Temperature: 18.5°C
📝 Conditions: Partly cloudy
💧 Humidity: 65%
💨 Wind Speed: 12.3 km/h
⏲️  Pressure: 1013.2 hPa

Data provided by Open-Meteo.com (free weather API)
```

## Weather Service

This app uses the **Open-Meteo** weather API:
- **Service**: [Open-Meteo.com](https://open-meteo.com)
- **Features**: Free, no registration required, no API key needed
- **Coverage**: Worldwide weather data from multiple sources
- **Data**: Real-time weather conditions and forecasts
- **Rate Limit**: Fair use policy (don't abuse the service)

## Supported City Formats

You can use various city name formats:

- **City name**: `London`, `Paris`, `Tokyo`
- **City, Country**: `London, UK`, `Paris, France`, `New York, USA`
- **City with spaces**: `"New York"`, `"San Francisco"`, `"Los Angeles"`
- **International cities**: `München`, `北京`, `São Paulo`

## Weather Data Provided

The app displays comprehensive weather information:

- **Temperature**: Current temperature in Celsius
- **Weather Conditions**: Clear sky, cloudy, rainy, snowy, etc.
- **Humidity**: Relative humidity as a percentage
- **Wind Speed**: Wind speed in kilometers per hour
- **Atmospheric Pressure**: Surface pressure in hectopascals (hPa)

## Quick Start Script

For easier usage, you can use the included shell script:

```bash
./weather.sh London
```

```bash
./weather.sh "New York"
```

```bash
./weather.sh "Paris, France"
```

## Error Handling

The app handles common error scenarios:
- Invalid city names
- Network connectivity issues
- Service unavailability
- Malformed API responses
- Cities not found in the database

## Development Notes

- Uses Open-Meteo's geocoding API to find city coordinates
- Fetches current weather data using latitude/longitude
- Simple JSON parsing using string manipulation
- No external dependencies beyond Roc standard library
- Comprehensive error handling and user-friendly messages

## API Endpoints Used

1. **Geocoding API**: `https://geocoding-api.open-meteo.com/v1/search`
   - Converts city names to coordinates
   - Supports multiple languages and formats

2. **Weather API**: `https://api.open-meteo.com/v1/forecast`
   - Provides current weather conditions
   - Includes temperature, humidity, pressure, wind, weather codes

## Weather Codes

The app interprets weather codes into human-readable descriptions:
- **0**: Clear sky
- **1-3**: Clear to overcast
- **45-48**: Fog conditions
- **51-55**: Drizzle (light to dense)
- **61-65**: Rain (slight to heavy)
- **71-77**: Snow conditions
- **80-82**: Rain showers
- **85-86**: Snow showers
- **95-99**: Thunderstorms

## Extending the App

You can enhance this app by adding:

### More Weather Details
- UV index and visibility
- Sunrise and sunset times
- Weather alerts and warnings
- Hourly and daily forecasts

### Better Formatting
- Colored output based on conditions
- Weather icons/emojis
- Temperature unit conversion (Fahrenheit, Kelvin)
- Localized weather descriptions

### Additional Features
- Multiple city comparison
- Weather history and trends
- Integration with system notifications
- Save favorite cities

## Troubleshooting

### "City not found" error:
- Check the spelling of the city name
- Try using "City, Country" format (e.g., "Paris, France")
- Some small towns might not be in the database
- Try nearby larger cities

### Network errors:
- Check your internet connection
- Verify that open-meteo.com is accessible
- Some corporate firewalls may block external APIs
- The service might be temporarily unavailable

### Roc compilation errors:
- Make sure you have the latest compatible version of Roc
- Verify the basic-cli platform URL is accessible
- Check that all imports are correct

## Why Open-Meteo?

Open-Meteo was chosen because:
- **Free**: No API key, no registration, no costs
- **Reliable**: High-quality weather data from multiple sources
- **Global**: Worldwide coverage including remote locations
- **Fast**: Quick response times and efficient APIs
- **Open Source**: Transparent and community-driven
- **Privacy-Friendly**: No tracking or personal data collection

## Contributing

Feel free to contribute improvements:
- Better JSON parsing with proper libraries
- Enhanced error messages and handling
- Additional weather parameters
- Unit tests and documentation
- Performance optimizations

## License

This project is open source and available under the MIT License.

## Acknowledgments

- **Open-Meteo** for providing free, high-quality weather data
- **Roc Language** community for the excellent platform
- **basic-cli** contributors for the HTTP client functionality