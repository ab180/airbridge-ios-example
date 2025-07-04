# Airbridge iOS SDK v4 Deeplink plan Example

## Getting Started

## Prerequisites

Before you begin, ensure you have met the following requirements:

- **Xcode**: The latest version of Xcode installed on your macOS system.
- **Swift Package Manager**: The SDK is integrated using Swift Package Manager, Apple's official dependency manager.

## Installation

1. Clone this repository
2. Open the project in Xcode
3. Build and run the project

## Test guide

### Deeplink settings
To set up a deep link, refer to the [Set up deep linking](https://help.airbridge.io/en/developers/ios-sdk-v4#set-up-deep-linking) link

### Deeplink test
You can test deep links using the following two methods:
1. Click on a custom scheme deep link starting with exabr:// with airbridge_referrer query parameter (e.g., exabr://example?airbridge_referrer=value)
2. Click on the Airbridge tracking link: https://abr.ge/4mw2j8

Confirm that the app launches and displays the deep link information.