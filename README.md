# 📍 Great Places App

Aplicativo Flutter para salvar lugares importantes, armazenando fotos e localização no banco de dados local (SQLite) e exibindo em mapa.

## 🚀 Funcionalidades

- Captura de imagem do lugar (com câmera ou galeria).
- Seleção de localização no mapa (Google Maps).
- Armazenamento local usando **sqflite**.
- Listagem dos lugares salvos.
- Visualização detalhada com:
  - Imagem do local
  - Endereço formatado
  - Localização exibida no mapa

## 🛠️ Tecnologias utilizadas

- [Flutter](https://flutter.dev/) (>=3.35.1)
- [Provider](https://pub.dev/packages/provider) para gerenciamento de estado
- [sqflite](https://pub.dev/packages/sqflite) para persistência local
- [path_provider](https://pub.dev/packages/path_provider) para manipulação de diretórios
- [google_maps_flutter](https://pub.dev/packages/google_maps_flutter) para mapas
- [location](https://pub.dev/packages/location) para obter coordenadas
- [http](https://pub.dev/packages/http) para requisições à API de geocoding

## 📂 Estrutura do projeto

```
lib/
├── models/         # Modelos (Place, PlaceLocation)
├── providers/      # Lógica com Provider (GreatPlaces)
├── screens/        # Telas (PlaceList, PlaceDetail, MapScreen, AddPlace)
├── utils/          # Utilitários (db_util, location_util)
├── widgets/        # componetização dos widgets (image_input, location_input)
└── main.dart       # Entry point
```

## 📱 Pré-requisitos

- Flutter SDK instalado (>=3.35.1)
- Configuração de API Key do Google Maps no `AndroidManifest.xml` e `AppDelegate.swift`

## ▶️ Como rodar

1. Clone o repositório:
   ```bash
   git clone https://github.com/RafaellaBarbosa/great_places.git
   ```
2. Instale as dependências:
   ```bash
   flutter pub get
   ```
3. Rode no emulador ou dispositivo físico:
   ```bash
   flutter run
   ```

## 🎯 Próximos passos

- Adicionar edição de lugares.
- Sincronizar com banco remoto (ex: Firebase).
- Melhorar UI com animações e design moderno.

---

👩‍💻 Desenvolvido por **Rafaella Barbosa Costa**
