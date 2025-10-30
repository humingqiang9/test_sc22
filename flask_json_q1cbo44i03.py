from flask import Flask, jsonify
import uuid

app = Flask(__name__)

@app.route('/data', methods=['GET'])
def get_data():
    """Route that returns JSON data"""
    data = {
        'id': str(uuid.uuid4()),
        'message': 'Hello, this is JSON data from Flask!',
        'status': 'success',
        'items': ['item1', 'item2', 'item3'],
        'metadata': {
            'version': '1.0',
            'timestamp': '2023-10-30'
        }
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask JSON API!'})

if __name__ == '__main__':
    # Only run the app if this file is executed directly
    # In production, you would use a WSGI server like Gunicorn
    app.run(debug=True, host='0.0.0.0', port=5000)