
# Online Grocery Marketplace - Real Voice Java Swing

This version has a REAL microphone-based voice feature.

## Technology

- Java Swing desktop GUI
- Java Sound API for microphone capture
- Vosk offline speech recognition
- Small English Vosk model
- Existing marketplace services for products/cart/orders
- No website

Vosk provides Java bindings and supports streaming recognition. Its small English model is intended for lightweight desktop/mobile use. The application captures 16-bit mono PCM microphone audio and sends chunks to the recognizer.

## Easiest Windows setup

1. Extract this ZIP.
2. Open the folder.
3. Double-click:

`run-real-voice.bat`

The first run downloads:
- Vosk Java library
- JNA
- ~40 MB Vosk English speech model

Internet is needed only for this first setup. After the model and libraries are downloaded, speech recognition runs locally/offline.

## If Windows blocks the microphone

Go to:

Settings > Privacy & security > Microphone

Enable:
- Microphone access
- Let desktop apps access your microphone

## Voice demo

Login as:

Customer:
customer@gmail.com
1234

Open:

Voice Commands

Click:

🎤 Start Listening

Say:

- "search rice"
- "show cart"
- "checkout"
- "orders"
- "browse"
- "add rice"

Click:

⏹ Stop

Then:

▶ Execute Command

The recognized command is sent to VoiceProcessingService and then to the relevant marketplace module.

## Architecture

Microphone
    ↓
Java Sound TargetDataLine
    ↓
16-bit PCM audio
    ↓
Vosk Recognizer
    ↓
Speech text
    ↓
VoiceProcessingService
    ↓
ProductService / CartService / OrderService
    ↓
GUI result

## Important

The previous GUI version only accepted typed commands. This version uses the computer microphone and actual speech-to-text.

Vosk dependency currently available on Maven Central is 0.3.45. The Vosk model list identifies `vosk-model-small-en-us-0.15` as a 40 MB lightweight English model.
