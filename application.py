from flask import Flask,request,jsonify
from tensorflow.keras.models import load_model
from tensorflow.keras.preprocessing.sequence import pad_sequences
import pickle
import re

emotion_labels = {
    0: 'sadness',
    1: 'joy',
    2: 'love',
    3: 'anger',
    4: 'fear'
}

model=load_model(r"model\sens.h5")
with open (r"model\senstok.pkl","rb") as f:
    tokenizer=pickle.load(f)

app=Flask(__name__)

@app.route("/predict", methods=["POST"])
def predict():
    data=request.get_json()
    text=data.get("text","")
    clean_text = re.sub(r'[^a-zA-Z\s]', '', text.lower())  
    seq = tokenizer.texts_to_sequences([clean_text])
    padded_seq = pad_sequences(seq, maxlen=200, padding='post')
    pred_probs = model.predict(padded_seq, verbose=0)[0] 
    pred = pred_probs.argmax()

    return jsonify({"emotion": emotion_labels[pred]})
    
if __name__ == "__main__":
    app.run(debug=True)    
