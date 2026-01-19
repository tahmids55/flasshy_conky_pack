#!/bin/bash

# 1. Get Location (Lat, Long, City) from ipinfo.io
LOCATION_JSON=$(curl -s ipinfo.io)
lat_long=$(echo $LOCATION_JSON | jq -r '.loc')
city=$(echo $LOCATION_JSON | jq -r '.city')

# Extract lat and long (split by comma)
lat=$(echo $lat_long | cut -d',' -f1)
long=$(echo $lat_long | cut -d',' -f2)

# Check if we got coordinates, if not exit with valid fallback
if [ -z "$lat" ] || [ -z "$long" ]; then
    echo "Offline"
    exit 0
fi

# 2. Get Weather from Open-Meteo
WEATHER_JSON=$(curl -s "https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$long&current_weather=true")

# Extract Temp and Weather Code
temp=$(echo $WEATHER_JSON | jq -r '.current_weather.temperature')
weather_code=$(echo $WEATHER_JSON | jq -r '.current_weather.weathercode')

# 3. Convert WMO Code to Text
# Codes from: https://open-meteo.com/en/docs
case $weather_code in
    0) condition="Clear" ;;
    1) condition="Mainly Clear" ;;
    2) condition="Partly Cloudy" ;;
    3) condition="Overcast" ;;
    45|48) condition="Fog" ;;
    51|53|55) condition="Drizzle" ;;
    56|57) condition="Freezing Drizzle" ;;
    61|63|65) condition="Rain" ;;
    66|67) condition="Freezing Rain" ;;
    71|73|75) condition="Snow" ;;
    77) condition="Snow Grains" ;;
    80|81|82) condition="Showers" ;;
    85|86) condition="Snow Showers" ;;
    95|96|99) condition="Thunderstorm" ;;
    *) condition="Unknown" ;;
esac

# Save City and Temp to temp files
echo "$city" > /tmp/curr_city
printf "%.1f°C\n" "$temp" > /tmp/curr_temp

# 4. Output: "Condition" only
printf "%s\n" "$condition"
