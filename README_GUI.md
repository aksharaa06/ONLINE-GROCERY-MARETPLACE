# Online Grocery Marketplace - Java Swing GUI

This is the visual desktop version of the Online Grocery Marketplace.

## Requirements
- JDK 17 or later (JDK 26 works)
- VS Code with Java support is optional
- No website
- No database
- No external libraries

## Run in VS Code terminal

From the project folder:

```powershell
javac src\grocery\*.java -d .
java -cp . grocery.MainGUI
```

A graphical window will open.

## Windows shortcut

Double-click `run-gui.bat`.

## Demo accounts

Customer:
- customer@gmail.com
- 1234

Seller:
- seller@gmail.com
- 1234

## Included modules

1. User Authentication
2. Seller Registration and Product Listing
3. Product Browsing and Search
4. Voice Processing
5. Cart and Order Placement
6. Delivery Preference and Order Tracking

The application stores data in `data/marketplace.dat`.

The voice module is implemented as a command-processing layer for a standalone Java application. It accepts typed speech-like commands and can later be connected to a real speech-to-text API.
