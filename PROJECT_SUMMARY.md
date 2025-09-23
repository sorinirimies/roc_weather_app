# Roc Weather App - Project Summary

A complete command-line weather application written in Roc that fetches real-time weather data using the Open-Meteo API.

## 🌟 Features

### Core Functionality
- **Real-time Weather Data**: Current temperature, humidity, wind speed, and atmospheric pressure
- **Global Coverage**: Works for cities worldwide using Open-Meteo's geocoding service
- **No API Key Required**: Free to use with no registration or authentication needed
- **Weather Descriptions**: Human-readable weather conditions (clear, cloudy, rainy, etc.)
- **Error Handling**: Comprehensive error messages for network issues, invalid cities, etc.

### User Experience
- **Simple CLI Interface**: Easy-to-use command-line tool
- **Beautiful Output**: Formatted weather display with emoji icons
- **Multiple Input Formats**: Supports "London", "New York", "Paris, France", etc.
- **Helper Script**: Convenient shell script wrapper with additional features

## 📁 Project Structure

```
roc_app/
├── main.roc              # Main Roc application
├── weather.sh            # Shell script wrapper
├── README.md             # Comprehensive documentation
└── PROJECT_SUMMARY.md    # This file
```

## 🔧 Technical Implementation

### Architecture
- **Language**: Roc (modern functional programming language)
- **Platform**: basic-cli v0.20.0 for HTTP requests and I/O
- **APIs Used**: 
  - Open-Meteo Geocoding API (city → coordinates)
  - Open-Meteo Weather API (coordinates → weather data)

### Key Components

#### 1. Main Application (`main.roc`)
- **Entry Point**: Handles command-line arguments and orchestrates the weather fetching process
- **Error Handling**: Comprehensive error types for HTTP, JSON parsing, and city lookup failures
- **Data Flow**: City name → Coordinates → Weather data → Formatted output

#### 2. Geocoding Service Integration
- **Function**: `getCoordinates!`
- **Purpose**: Converts city names to latitude/longitude coordinates
- **Features**: URL encoding for special characters, JSON parsing for API responses

#### 3. Weather Data Retrieval
- **Function**: `getWeatherData!`
- **Purpose**: Fetches current weather using coordinates
- **Data Points**: Temperature, humidity, pressure, wind speed, weather codes

#### 4. JSON Parsing
- **Approach**: Simple string manipulation (no external JSON library)
- **Functions**: `findValue`, `findNameValue`, `findCurrentValue`
- **Robustness**: Handles malformed responses gracefully

#### 5. Weather Code Translation
- **Function**: `getWeatherDescription`
- **Purpose**: Converts numeric weather codes to human-readable descriptions
- **Coverage**: Clear sky, clouds, precipitation, fog, thunderstorms

#### 6. Output Formatting
- **Function**: `formatWeather`
- **Style**: Unicode icons, clear layout, professional presentation
- **Information**: Location, temperature, conditions, humidity, wind, pressure

### Error Handling Strategy
- **Network Errors**: Timeout, connection issues, HTTP errors
- **Data Errors**: Invalid JSON, missing fields, malformed responses
- **User Errors**: Invalid city names, incorrect usage
- **Graceful Degradation**: Meaningful error messages for all failure modes

## 🛠️ Shell Script Features (`weather.sh`)

### Enhanced User Experience
- **Prerequisites Check**: Verifies Roc installation
- **Connectivity Test**: Pings Open-Meteo service
- **Colored Output**: Status messages with visual indicators
- **Usage Help**: Comprehensive help with examples
- **Error Diagnostics**: Troubleshooting suggestions

### Features
- ✅ Automatic dependency verification
- 🌐 Internet connectivity testing
- 🎨 Colored status messages
- 📚 Popular cities suggestions
- 🔧 Troubleshooting guidance

## 📊 Data Sources

### Open-Meteo APIs
- **Geocoding**: `https://geocoding-api.open-meteo.com/v1/search`
  - Converts city names to coordinates
  - Supports international cities and multiple languages
  
- **Weather**: `https://api.open-meteo.com/v1/forecast`
  - Provides current weather conditions
  - High-quality data from multiple meteorological sources

### Data Quality
- **Sources**: European Centre for Medium-Range Weather Forecasts (ECMWF), National Weather Service, and others
- **Coverage**: Global weather data
- **Update Frequency**: Real-time updates
- **Accuracy**: Professional-grade meteorological data

## 🚀 Usage Examples

### Basic Usage
```bash
roc main.roc London
roc main.roc "New York"
roc main.roc "Tokyo, Japan"
```

### Shell Script Usage
```bash
./weather.sh London
./weather.sh "Paris, France"
./weather.sh --help
```

### Sample Output
```
🌤️  Weather for London
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
🌡️  Temperature: 18.5°C
📝 Conditions: Partly cloudy
💧 Humidity: 65%
💨 Wind Speed: 12.3 km/h
⏲️  Pressure: 1013.2 hPa

Data provided by Open-Meteo.com
```

## 🔍 Code Quality

### Functional Programming Principles
- **Pure Functions**: Most functions are side-effect free
- **Immutable Data**: All data structures are immutable
- **Error Types**: Explicit error handling with Result types
- **Composability**: Functions can be easily combined and tested

### Type Safety
- **Strong Typing**: All functions have explicit type signatures
- **Error Variants**: Comprehensive error type definitions
- **Pattern Matching**: Exhaustive pattern matching for safety

### Performance
- **Minimal Dependencies**: Only uses basic-cli platform
- **Efficient String Operations**: Optimized string manipulation
- **Single Request Flow**: Minimal API calls per weather lookup

## 🌍 Supported Locations

### Global Coverage
- **Major Cities**: All major world cities supported
- **International Names**: Unicode city names supported
- **Country Specification**: "City, Country" format recommended for disambiguation
- **Special Characters**: Proper URL encoding for international names

### Input Formats
- Simple names: `London`, `Paris`, `Tokyo`
- With country: `London, UK`, `Paris, France`, `New York, USA`
- Special characters: `München`, `São Paulo`, `北京`

## 🛡️ Error Handling

### Network Resilience
- **Timeout Handling**: 10-second timeout for all requests
- **Connection Errors**: Clear messages for network issues
- **Service Unavailability**: Graceful handling of API downtime

### User Input Validation
- **City Validation**: Checks for valid city names
- **Empty Input**: Handles missing arguments
- **Special Characters**: Proper encoding for international cities

### Debugging Support
- **Detailed Error Messages**: Specific error descriptions
- **Troubleshooting Hints**: Suggestions for common issues
- **Exit Codes**: Proper exit codes for scripting

## 🔮 Future Enhancement Opportunities

### Extended Weather Data
- **Forecasts**: 7-day weather forecasts
- **Hourly Data**: Detailed hourly predictions
- **Weather Alerts**: Severe weather warnings
- **Historical Data**: Past weather information

### User Experience Improvements
- **Configuration**: User preferences and default cities
- **Multiple Cities**: Compare weather across cities
- **Units**: Support for Fahrenheit and other units
- **Themes**: Different output styles and colors

### Technical Enhancements
- **Caching**: Local caching for recent queries
- **Async Operations**: Parallel requests for multiple cities
- **JSON Library**: More robust JSON parsing
- **Testing**: Comprehensive test suite

## 📄 License

This project is open source and available under the MIT License.

## 🙏 Acknowledgments

- **Open-Meteo**: For providing free, high-quality weather data
- **Roc Language**: For the excellent functional programming platform
- **basic-cli**: For the HTTP client and I/O capabilities

---

*Created with Roc - A fast, friendly, functional language.*