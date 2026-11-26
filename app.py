from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return """
    <h1>Project 8: Docker Application</h1>
    <h2>Congratulations!</h2>
    <p>My Flask application is running inside a Docker container.</p>
    """

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

