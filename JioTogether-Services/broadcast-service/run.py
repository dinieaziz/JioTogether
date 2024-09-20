from utils import *
from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

@app.route('/')
def home():
    return "JioTogether Broadcast Service!"

@app.route('/update', methods=['POST'])
def push_to_redis():
    # Initialise response
    response = {
        'status': False,
        'message': "Erroneous response"
    }
    
    # Parse inputs
    key = request.form.get('key')
    sender = request.form.get('sender')
    recipient = request.form.get('recipient')
    subject = request.form.get('subject')
    message = request.form.get('message')

    # Add entry to Redis
    add_entry(key, sender, recipient, subject, message)
    response['status'] = True
    response['message'] = "Success!"
    return jsonify(response)

if __name__ == '__main__':
    # Start the listener in a separate thread
    listener_thread = threading.Thread(target=listen_for_new_entries)
    listener_thread.daemon = True
    listener_thread.start()

    #Start Flask
    app.run(host=FLASK_HOST, port=FLASK_PORT, threaded=FLASK_THREADED, debug=FLASK_DEBUG)

    listener_thread.join()