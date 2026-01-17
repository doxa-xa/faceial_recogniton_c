from flask import Flask, render_template, request
import requests,os
from PIL import Image
from pillow_heif import register_heif_opener

SERVER_IP = "192.168.1.23" # Example: "192.168.1.105"
SERVER_PORT = 8000
API_URL = f"http://{SERVER_IP}:{SERVER_PORT}/upload_image/"

app = Flask(__name__)



register_heif_opener()

def convert_hiec(file) -> str:
    image = Image.open(file.filename)
    new_name = f"{file.filename}.jpg"
    image.convert("RGB").save(new_name)
    return new_name

@app.route('/', methods=['GET','POST'])
def index():
    if request.method == 'GET':
        return render_template('index.html')
    else:
        files = request.files.getlist('pic')
        for file in files:
            file.save(file.filename)
            if file.filename.split('.')[-1].lower() in ['hiec','hief']:
                file.filename = convert_hiec(file)
            with open(f"./{file.filename}", 'rb') as upload_file:
                res = requests.post(API_URL,files={"file":(os.path.basename(file.filename),upload_file,"image/jpeg")})
                res.raise_for_status()
        return render_template('index.html')



if __name__ == '__main__':
    app.run(debug=True)