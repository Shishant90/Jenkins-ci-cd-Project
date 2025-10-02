from flask import Flask, jsonify, render_template_string

app = Flask(__name__)

@app.route('/')
def hello():
    html_template = """
    <!DOCTYPE html>
    <html>
    <head>
        <title>Shishant Kanojia Site</title>
        <style>
            body { font-family: Arial, sans-serif; text-align: center; background: linear-gradient(45deg, #ff6b6b, #4ecdc4, #45b7d1, #96ceb4); margin: 0; padding: 50px; }
            .welcome { font-size: 3em; color: white; text-shadow: 2px 2px 4px rgba(0,0,0,0.5); margin: 20px; }
            .subtitle { font-size: 1.5em; color: #fff; margin: 20px; }
        </style>
    </head>
    <body>
        <h1 class="welcome">🎉 Hello Dosto! 🎉</h1>
        <p class="subtitle">Welcome back to Shishant Kanojia Site</p>
    </body>
    </html>
    """
    return render_template_string(html_template)

@app.route('/api')
def api():
    return jsonify({"message": "Hello Dosto! Welcome to Shishant Kanojia Site", "status": "success"})

@app.route('/health')
def health():
    return jsonify({"status": "healthy"})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080, debug=True)