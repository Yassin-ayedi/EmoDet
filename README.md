# Emotion Detection Project
<img width="1260" height="676" alt="image" src="https://github.com/user-attachments/assets/19674d6e-ada9-47e9-81a2-d861813d8525" />


This project is a simple **emotion detection system** that classifies the emotion of a given text message. It was built mainly to practice **TensorFlow basics** and will be improved in the future with a larger dataset and more advanced features.

The project includes:
- 🧠 A **TensorFlow model** for text-based emotion detection.
- 🌐 A **Flask API backend** to serve predictions from the trained model.
- 🎨 A **Flutter UI** with a brief mention of **Rive animation** to express the predicted emotion.
- 🎥 A **demo video (desktop app)** to show the project in action.

The original Rive animation was obtained from the **Rive Marketplace**: [Mood Tracker Rive File](https://rive.app/marketplace/15808-29892-mood-tracker). It has been slightly customized (background removed and resized) for the Flutter app.

## 📂 Project Structure

```
EmotionDetection/
│
├── ui/                     # Flutter project (frontend)
│   └── assets/            # Contains customized Rive animation files
│
├── application.py         # Flask application (API server)
│
├── EmoDet.ipynb          # Jupyter Notebook - model building & tokenizer training
│
├── model/                # Saved TensorFlow model + tokenizer
│   ├── emotion_model.h5
│   └── tokenizer.pkl
│
├── demo.mp4              # Video demo of the desktop app
│
└── README.md             # Project documentation
```

## 🚀 Features

- Enter a message, and the system predicts the **emotion** (e.g., happy, sad, angry, love, scared).
- **Custom Rive animation** briefly visualizes the predicted emotion in the Flutter UI.
- Includes a **video demo** of the desktop application.

## ⚙️ Setup & Installation

### 1. Clone the repository
```bash
git clone https://github.com/your-username/emotion-detection.git
cd emotion-detection
```

### 2. Backend Setup (Python/Flask)
Install Python dependencies:
```bash
pip install -r requirements.txt
```

### 3. Frontend Setup (Flutter)
Go to the UI folder:
```bash
cd ui
```

Get Flutter dependencies:
```bash
flutter pub get
```

### 4. Running the Application

#### Start the Flask API server:
```bash
python application.py
```

#### Run the Flutter app:
```bash
cd ui
flutter run
```

## 🛠️ Technologies Used

- **TensorFlow** - Machine learning model for emotion detection
- **Flask** - Backend API server
- **Flutter** - Cross-platform UI framework
- **Rive** - Interactive animations
- **Python** - Backend programming language
- **Dart** - Flutter programming language

## 📱 Usage

1. Start the Flask API server
2. Launch the Flutter application
3. Enter a text message in the input field
4. The system will predict the emotion and display it with a corresponding Rive animation


## 📺 Demo

Check out the `demo.mp4` file to see the application in action!

## 🤝 Contributing

Feel free to fork this project and submit pull requests. Any contributions to improve the model accuracy or add new features are welcome!
