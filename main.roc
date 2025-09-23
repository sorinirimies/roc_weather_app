app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.20.0/X73hGh05nNTkDHU06FHC0YfFaQB1pimX7gncRcao5mU.tar.br" }

import pf.Stdout
import pf.Http
import pf.Arg

main! : List Arg.Arg => Result {} [Exit I32 Str]
main! = |args|
    when List.len args is
        2 ->
            # Get the city argument (skip program name)
            city =
                when List.get args 1 is
                    Ok arg ->
                        Arg.display arg

                    Err _ ->
                        ""

            when fetchWeather! city is
                Ok weatherText ->
                    _ = Stdout.line! weatherText
                    Ok {}

                Err err ->
                    errorMsg = errorToString err
                    _ = Stdout.line! errorMsg
                    Err (Exit 1 "Weather fetch failed")

        _ ->
            _ = showUsage! {}
            Err (Exit 1 "Invalid usage")

fetchWeather! : Str => Result Str [HttpError, JsonError, CityNotFound]
fetchWeather! = |city|
    # First get coordinates for the city
    when getCoordinates! city is
        Ok coords ->
            getWeatherData! coords

        Err err ->
            Err err

getCoordinates! : Str => Result { lat : Str, lon : Str, name : Str } [HttpError, JsonError, CityNotFound]
getCoordinates! = |city|
    cityEncoded = encodeCity city
    url = Str.concat "https://geocoding-api.open-meteo.com/v1/search?name=" (Str.concat cityEncoded "&count=1&language=en&format=json")

    request = {
        method: GET,
        headers: [],
        uri: url,
        body: [],
        timeout_ms: TimeoutMilliseconds 10000,
    }

    when Http.send! request is
        Ok response ->
            when Str.from_utf8 response.body is
                Ok jsonStr ->
                    parseCoordinates jsonStr

                Err _ ->
                    Err JsonError

        Err _ ->
            Err HttpError

parseCoordinates : Str -> Result { lat : Str, lon : Str, name : Str } [JsonError, CityNotFound]
parseCoordinates = |jsonStr|
    if Str.contains jsonStr "\"results\":[]" then
        Err CityNotFound
    else
        # Simple parsing - look for values
        when (findValue jsonStr "\"latitude\":", findValue jsonStr "\"longitude\":", findNameValue jsonStr "\"name\":\"") is
            (Ok lat, Ok lon, Ok name) ->
                Ok { lat, lon, name }

            _ ->
                Err JsonError

findValue : Str, Str -> Result Str [NotFound]
findValue = |text, key|
    when Str.split_first text key is
        Ok { after } ->
            # Get everything after the colon until comma or closing bracket
            cleaned = Str.trim after
            beforeComma =
                when Str.split_first cleaned "," is
                    Ok result1 ->
                        Str.trim result1.before

                    Err _ ->
                        # No comma, try bracket
                        when Str.split_first cleaned "}" is
                            Ok result2 ->
                                Str.trim result2.before

                            Err _ ->
                                ""

            if Str.is_empty beforeComma then
                Err NotFound
            else
                Ok beforeComma

        Err _ ->
            Err NotFound

findNameValue : Str, Str -> Result Str [NotFound]
findNameValue = |text, key|
    when Str.split_first text key is
        Ok { after } ->
            when Str.split_first after "\"" is
                Ok { before } ->
                    Ok before

                Err _ ->
                    Err NotFound

        Err _ ->
            Err NotFound

getWeatherData! : { lat : Str, lon : Str, name : Str } => Result Str [HttpError, JsonError]
getWeatherData! = |coords|
    baseUrl = "https://api.open-meteo.com/v1/forecast?latitude="
    url1 = Str.concat baseUrl coords.lat
    url2 = Str.concat url1 "&longitude="
    url3 = Str.concat url2 coords.lon
    url = Str.concat url3 "&current=temperature_2m,relative_humidity_2m,surface_pressure,wind_speed_10m,weather_code&timezone=auto"

    request = {
        method: GET,
        headers: [],
        uri: url,
        body: [],
        timeout_ms: TimeoutMilliseconds 10000,
    }

    when Http.send! request is
        Ok response ->
            when Str.from_utf8 response.body is
                Ok jsonStr ->
                    parseWeather jsonStr coords.name

                Err _ ->
                    Err JsonError

        Err _ ->
            Err HttpError

parseWeather : Str, Str -> Result Str [JsonError]
parseWeather = |jsonStr, cityName|
    # Extract values from the current object
    when
        (
            findCurrentValue jsonStr "\"temperature_2m\":",
            findCurrentValue jsonStr "\"relative_humidity_2m\":",
            findCurrentValue jsonStr "\"surface_pressure\":",
            findCurrentValue jsonStr "\"wind_speed_10m\":",
            findCurrentValue jsonStr "\"weather_code\":",
        )
    is
        (Ok temp, Ok humidity, Ok pressure, Ok wind, Ok code) ->
            description = getWeatherDescription code
            weatherText = formatWeather cityName temp humidity pressure wind description
            Ok weatherText

        _ ->
            Err JsonError

findCurrentValue : Str, Str -> Result Str [NotFound]
findCurrentValue = |jsonStr, key|
    when Str.split_first jsonStr "\"current\":{" is
        Ok { after } ->
            findValue after key

        Err _ ->
            Err NotFound

getWeatherDescription : Str -> Str
getWeatherDescription = |codeStr|
    # Convert string to basic weather description
    if Str.contains codeStr "0" then
        "Clear sky"
    else if Str.contains codeStr "1" then
        "Mainly clear"
    else if Str.contains codeStr "2" then
        "Partly cloudy"
    else if Str.contains codeStr "3" then
        "Overcast"
    else if Str.contains codeStr "45" then
        "Fog"
    else if Str.contains codeStr "51" then
        "Light drizzle"
    else if Str.contains codeStr "53" then
        "Moderate drizzle"
    else if Str.contains codeStr "61" then
        "Light rain"
    else if Str.contains codeStr "63" then
        "Moderate rain"
    else if Str.contains codeStr "65" then
        "Heavy rain"
    else if Str.contains codeStr "71" then
        "Light snow"
    else if Str.contains codeStr "73" then
        "Moderate snow"
    else if Str.contains codeStr "95" then
        "Thunderstorm"
    else
        "Unknown conditions"

formatWeather : Str, Str, Str, Str, Str, Str -> Str
formatWeather = |city, temp, humidity, pressure, wind, description|
    line1 = Str.concat "🌤️  Weather for " city
    line2 = Str.concat line1 "\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n🌡️  Temperature: "
    line3 = Str.concat line2 temp
    line4 = Str.concat line3 "°C\n📝 Conditions: "
    line5 = Str.concat line4 description
    line6 = Str.concat line5 "\n💧 Humidity: "
    line7 = Str.concat line6 humidity
    line8 = Str.concat line7 "%\n💨 Wind Speed: "
    line9 = Str.concat line8 wind
    line10 = Str.concat line9 " km/h\n⏲️  Pressure: "
    line11 = Str.concat line10 pressure
    final = Str.concat line11 " hPa\n\nData provided by Open-Meteo.com"
    final

encodeCity : Str -> Str
encodeCity = |city|
    city
    |> Str.replace_each " " "%20"
    |> Str.replace_each "," "%2C"

showUsage! : {} => Result {} []
showUsage! = |{}|
    when Stdout.line! "" is
        Ok _ ->
            when Stdout.line! "🌤️  Roc Weather App" is
                Ok _ ->
                    when Stdout.line! "" is
                        Ok _ ->
                            when Stdout.line! "Usage: roc main.roc <city_name>" is
                                Ok _ ->
                                    when Stdout.line! "" is
                                        Ok _ ->
                                            when Stdout.line! "Examples:" is
                                                Ok _ ->
                                                    when Stdout.line! "  roc main.roc London" is
                                                        Ok _ ->
                                                            when Stdout.line! "  roc main.roc \"New York\"" is
                                                                Ok _ ->
                                                                    when Stdout.line! "  roc main.roc \"Paris, France\"" is
                                                                        Ok _ ->
                                                                            when Stdout.line! "" is
                                                                                Ok _ ->
                                                                                    when Stdout.line! "✨ No API key required! Uses Open-Meteo API." is
                                                                                        Ok _ ->
                                                                                            Ok {}

                                                                                        Err _ ->
                                                                                            Ok {}

                                                                                Err _ ->
                                                                                    Ok {}

                                                                        Err _ ->
                                                                            Ok {}

                                                                Err _ ->
                                                                    Ok {}

                                                        Err _ ->
                                                            Ok {}

                                                Err _ ->
                                                    Ok {}

                                        Err _ ->
                                            Ok {}

                                Err _ ->
                                    Ok {}

                        Err _ ->
                            Ok {}

                Err _ ->
                    Ok {}

        Err _ ->
            Ok {}

errorToString : [HttpError, JsonError, CityNotFound] -> Str
errorToString = |err|
    when err is
        HttpError -> "❌ Network error - check your internet connection"
        JsonError -> "📄 Error parsing weather data"
        CityNotFound -> "🏙️  City not found - please check the spelling"
