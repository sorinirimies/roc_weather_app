#!/bin/bash

# Roc Weather App Runner
# Simple weather checking without API keys required

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if Roc is installed
check_roc() {
    if ! command -v roc &> /dev/null; then
        print_error "Roc is not installed or not in PATH"
        echo "Please install Roc from: https://roc-lang.org"
        exit 1
    fi
}

# Check internet connectivity
check_internet() {
    if ! ping -c 1 open-meteo.com &> /dev/null; then
        print_warning "Cannot reach Open-Meteo weather service"
        echo "Please check your internet connection"
        echo "The weather service might be temporarily unavailable"
        return 1
    fi
    return 0
}

# Show usage information
show_usage() {
    echo "🌤️  Roc Weather App"
    echo ""
    echo "Usage: $0 [city name]"
    echo ""
    echo "Examples:"
    echo "  $0 London"
    echo "  $0 \"New York\""
    echo "  $0 \"San Francisco\""
    echo "  $0 Tokyo"
    echo "  $0 Paris,FR"
    echo "  $0 LAX              # Airport code"
    echo ""
    echo "Features:"
    echo "  ✓ No API key required"
    echo "  ✓ Free weather data from Open-Meteo"
    echo "  ✓ Works worldwide with detailed info"
    echo "  ✓ Temperature, humidity, wind, pressure"
    echo ""
}

# Show popular cities for quick selection
show_popular_cities() {
    echo "🌍 Popular cities you can try:"
    echo ""
    echo "  Americas:  New York, Los Angeles, Toronto, Mexico City"
    echo "  Europe:    London, Paris, Berlin, Rome, Madrid"
    echo "  Asia:      Tokyo, Beijing, Mumbai, Seoul, Bangkok"
    echo "  Oceania:   Sydney, Melbourne, Auckland"
    echo "  Africa:    Cairo, Lagos, Johannesburg"
    echo ""
}

# Main execution
main() {
    # Check if help is requested
    if [[ "$1" == "-h" || "$1" == "--help" || "$1" == "help" ]]; then
        show_usage
        show_popular_cities
        exit 0
    fi

    # Check if city name is provided
    if [ $# -eq 0 ]; then
        print_warning "No city name provided"
        echo ""
        show_usage
        exit 1
    fi

    # Perform checks
    print_info "Checking prerequisites..."
    check_roc

    print_info "Checking internet connectivity..."
    if ! check_internet; then
        print_error "Internet connectivity check failed"
        echo ""
        echo "Troubleshooting tips:"
        echo "• Check your internet connection"
        echo "• Try accessing open-meteo.com in your browser"
        echo "• Some corporate firewalls may block external APIs"
        echo "• The service might be temporarily down"
        exit 1
    fi

    # Get the city name (join all arguments with spaces)
    CITY="$*"

    print_info "Fetching weather for: $CITY"
    echo ""

    # Run the Roc weather app
    if roc main.roc "$CITY"; then
        print_success "Weather data retrieved successfully!"
    else
        exit_code=$?
        print_error "Failed to fetch weather data (exit code: $exit_code)"
        echo ""
        echo "Common issues:"
        echo "• Check your internet connection"
        echo "• Verify the city name spelling"
        echo "• Try using 'City, Country' format (e.g., 'Paris, France')"
        echo "• Check spelling - some small towns may not be available"
        echo "• The weather service might be temporarily unavailable"
        exit $exit_code
    fi
}

# Run main function with all arguments
main "$@"
