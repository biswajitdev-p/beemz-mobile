# Beemz

Beɘmz is a trusted app that brings together people and places allowing you to discover, chat, share, follow, connect at events and ride share all in one convenient platform. 

## Table of Contents

##### 1. [Getting Started](#getting-started)
   - [Prerequisites](#prerequisites)
   - [Installation](#installation)
   - [Running the App](#running-the-app)
##### 2. [Project Structure](#project-structure)
##### 3. [Contributing](#contributing)
##### 4. [Contact](#contact)
##### 5. [Run commands from project root directory](#Run-commands-from-project-root-directory)

## Getting Started

### 1. Prerequisites
- Flutter version 3.22.1
- Dart version 3.4.1
- Platform android-34, build-tools 35.0.0
- Java version OpenJDK Runtime Environment (build 17.0.9+0-17.0.9b1087.7-11185874)
- Xcode - develop for iOS and macOS (Xcode 15.3)
- CocoaPods version 1.15.2

### 2. Installation

- Clone the repository:

   ```bash
   git clone https://gitlab.com/beemz_code_view/beemz-mobile_20052024.git
   ```

- Navigate to the project directory:

   ```bash
   cd beemz-mobile_20052024
   ```

- Install dependencies:

    ```bash
   flutter pub get
   ```

### 3. Running the App

- Run the app on a connected device or emulator:

    ```bash
   flutter run
   ```

## Project Structure

Here's an overview of the project folder structure:

```plaintext
├── assets/                          
    ├── fonts/                       # Folder for storing app font files
    ├── icons/                       # Folder for storing app icon files
    ├── images/                      # Folder for storing app image files
├── country_picker/                  # Customized package for country selection
├── data/                            # Directory for data-related files (e.g., models, repositories)
├── flutter_cache_manager/           # Customized package for cache management
├── flutter_flushbar-0.0.2/          # Customized package for displaying in-app notifications
├── helpers/                         # Directory for helper functions or utilities
├── layout/                          # Directory for layout-related files (e.g., themes, screen structures)
├── lib/                             
    ├── app/                         # Contains app-specific configurations (e.g., main app file)
    ├── common/                      # Contains common utilities and constants used across the app
    ├── constant/                    # Directory for app constants
    ├── di/                          # Dependency injection setup files
    ├── environment/                 # Environment configurations (e.g., dev, prod)
    ├── generated/                   # Generated files (e.g., localization, build files)
    ├── google_place_flutter/        # Customized package for Google Places API integration
    ├── l10n/                        # Localization files
    ├── packages/                    # Additional packages or modules
    ├── permission/                  # Files related to handling permissions within the app
    ├── ui/                          # User interface-related files (e.g., screens, widgets)
    ├── utils/                       # Utility functions and extensions
    ├── widgets/                     # Reusable Flutter widgets
├── local_auth_lib/                  # Customized package for local authentication
├── network_lib/                     # Network-related libraries and API handling
├── permission_manager/              # Customized package for managing permissions
├── resources/                       # Directory for storing resource files (e.g., strings, colors, assets)

```

## Contributing

Guidelines for contributing to the project. Mention any coding standards, branch naming conventions, and how to submit pull requests.

- Fork the repository:
- Create a new branch:

   ```bash
   git checkout -b feature-name
   ```

- Make your changes and commit them:

   ```bash
   git commit -m 'Add some feature'
   ```

- Push to the branch:

   ```bash
   git push origin feature-name
   ```

- Submit a pull request.

## Contact

Provide contact information or ways to reach out for support or questions.

- Email : kreddy.email@gmail.com, sean.meyer0@gmail.com

## Run commands from project root directory
- Install dependencies:

```sh
   dart pub run build_runner build --delete-conflicting-outputs
   ```

- Fix errors on `data.config.dart` file manually (need to add async await methods)
- execute `flutter run` command
