from utils import *
from flask import Flask, request
import threading
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

@app.route('/')
def home():
    return "JioTogether Broadcast Service!"

@app.route('/update', methods=['POST'])
def push_to_redis():
    data = request.json
    key = data.get('key')
    sender = data.get('sender')
    recipient = data.get('recipient')
    subject = data.get('subject')
    message = data.get('message')

    add_entry(key, sender, recipient, subject, message)
    return jsonify({"status": "success"}), 200

if __name__ == '__main__':
    # add_entry("Organisation Name", "Recipient Email", "Subject", "Message Here!\nhellohello")
    # listen_for_new_entries()
    # Start the listener in a separate thread
    listener_thread = threading.Thread(target=listen_for_new_entries)
    listener_thread.daemon = True
    listener_thread.start()

    #Start Flask
    app.run(host=FLASK_HOST, port=FLASK_PORT, threaded=FLASK_THREADED, debug=FLASK_DEBUG)
