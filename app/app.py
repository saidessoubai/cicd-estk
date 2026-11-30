from flask import Flask, jsonify
import os
app = Flask(__name__)
VERSION = os.getenv("APP_VERSION", "v1.0.0")
@app.route("/")
def home():
    return jsonify({"message": "Bonjour ESTK - Pipeline CI/CD !", "version": VERSION, "status": "OK"})
    return "Hello ESTK - Version 2" 
@app.route("/health")
def health():
    return jsonify({"status": "healthy", "version": VERSION}), 200
@app.route("/api/info")
def info():
    return jsonify({"projet": "Pipeline CI/CD", "outils": ["Jenkins","Docker","Kubernetes"], "auteurs": ["ESSOUBAI Said","HAMDADA Youness"]})
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
