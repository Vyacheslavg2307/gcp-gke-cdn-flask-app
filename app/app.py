from flask import Flask, render_template, jsonify
import os
import socket
import datetime

app = Flask(__name__)

@app.route('/')
def index():
    """Main page with UI"""
    return render_template('index.html')

@app.route('/health')
def health():
    """Health check endpoint for load balancer"""
    return jsonify({
        'status': 'healthy',
        'timestamp': datetime.datetime.utcnow().isoformat()
    }), 200

@app.route('/api/info')
def info():
    """Return application and environment info"""
    return jsonify({
        'app_name': 'GCP IDP Demo App',
        'hostname': socket.gethostname(),
        'environment': os.getenv('ENVIRONMENT', 'production'),
        'version': '1.0.0',
        'timestamp': datetime.datetime.utcnow().isoformat()
    })

@app.route('/api/info/architecture')
def architecture_info():
    """Return information about the two-origin CDN architecture"""
    return jsonify({
        'architecture': 'Two-origin CDN (matches AWS CloudFront)',
        'origin_1': {
            'type': 'GKE Application (this Flask app)',
            'serves': 'Dynamic content',
            'paths': ['/', '/api/*'],
            'cdn_enabled': True
        },
        'origin_2': {
            'type': 'GCS Bucket',
            'serves': 'Static files',
            'paths': ['/static/*'],
            'cdn_enabled': True,
            'note': 'Files served directly from bucket, bypassing this application'
        },
        'example_static_files': [
            '/static/test-image.jpeg'
        ]
    })

@app.route('/api/demo-content')
def demo_content():
    """Return some demo dynamic content from the application"""
    return jsonify({
        'message': 'This is dynamic content from the GKE Flask application (CDN origin 1)',
        'data': {
            'users': ['Alice', 'Bob', 'Charlie'],
            'count': 3,
            'timestamp': datetime.datetime.utcnow().isoformat()
        }
    })

if __name__ == '__main__':
    # Run on port 8080 for GKE
    app.run(host='0.0.0.0', port=8080, debug=False)
