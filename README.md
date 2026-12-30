# PlantUML4iPad

## Description

> Native PlantUML Editor thought for iPad providing a improved user experience to use this popular "diagram-as-code" tool 

This is a native PlantUML editor app for iPad. It allows using iPad to draw diagrams in effective way. It includes use of AI to helping drawing process. 

From version `4.0.0` we have added integration with [Apple Foundation Model](https://developer.apple.com/) that support:
  - On device Apple foundation model 
  - Any OpenAI compatible inference engine like **OLLAMA** or OpenAI Paid Account using an **API KEY**


_Promotional Text_ 🤞

> This is a (first  🤔) native Plantuml Editor App for iPad with AI capabilities. Developed by a Plantuml lover to enjoy the writing of diagrams on this excellent device

## Features 🦾

1. Create,Update,Delete plantUML Documents
2. Share Documents with iCLoud
3. Apple foundation model integration
    > You can use **on device Apple foundation model**, Any **OpenAI compatible inference engine** like **OLLAMA** or a valid [OpenAI] API KEY (i.e. Paid Account)** to use this feature where the secrets will be stored in device's keychain
    * Drawing
        * Draw Diagram using either Pencil or Fingers.
        * Load Image from device's photo library or files.
        * Processing hand drawn diagram through an vision model to automatically generate plantUML script.
        * PlantUML script will include also a legend with detailed description of drawing.
    * Prompt     
        * Prompt your diagram request in natural language
        * Undo Prompt
        * Prompt's History 
        * choose AI Model to use for processing the diagram 
4. Text Editor
    * Auto save over modification
    * Provide **syntax highlighting** and auto completion **diagram snippets** through [ace] editor
5. Diagram Preview 
    > Preview relies on [PlantUML online server] so it requires internet connection
    * Built in cache management
    * Scale to fit
    * Share Image (AirDrop, iCloud, Other App, ...)

## App Store

See the App on [App Store](https://apps.apple.com/us/app/plantuml-app/id6444164984) 👀


[openai]: https://openai.com
[ace]: https://ace.c9.io
[OpenAI Vision API]: https://platform.openai.com/docs/guides/vision
[PlantUML online server]: https://plantuml.com/server
[usecase]: https://plantuml.com/usecase
