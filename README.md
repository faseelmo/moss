# MOSS Self hosting toolkit

## Architecture

Nginx (Reverse Proxy): The entry point. Handles HTTPS encryption, certificate management, and redirects all HTTP traffic to HTTPS.

Apache (Ubuntu 24.04): The backend server. Hosts the actual website files and is only accessible through the proxy.

## Directory Structure

`apache/`: Contains the Dockerfile for the web server.  
`website-container/`: Contains the website's HTML/CSS files.  
`scripts/`: Contains management scripts and SSL certificates.  
`reverse-proxy.conf.template`: The Nginx configuration template.  

## Setup Instructions

1. Generate SSL Certificates

    Run the certificate generation script to create local SSL keys.

    ```Bash
    ./scripts/generate-certs.sh
    ```

2. Start the Services

    Use the start script to build and launch the containers.

    ```Bash
    ./scripts/start.sh
    ```

3. Access the Site

    Navigate to http://localhost. The system will automatically redirect you to https://localhost.  
    Note: Since the local certificate is self-signed, you must click Advanced and Proceed in your browser to view the site.