from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return "<h1>Hello from my Docker Container on AWS! 🚀  Made By Habiba Basathia</h1>"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)