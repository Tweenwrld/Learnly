# Linux Assessment: WordPress + MySQL on Docker

## Overview
This project sets up a WordPress site backed by a MySQL database using Docker containers on an Amazon EC2 instance running Amazon Linux 2.

## Files
- `install_docker.sh`: Installs Docker and starts the service.
- `launch_wordpress.sh`: Pulls images and runs WordPress + MySQL containers.
- `wordpress_setup.png`: Screenshot of the WordPress setup page.

## Setup Instructions

### 1. Install Docker
```bash
chmod +x install_docker.sh
./install_docker.sh
Log out and back in to apply Docker group permissions.
```

### 2. Launch WordPress + MySQL
```bash
chmod +x launch_wordpress.sh
./launch_wordpress.sh
```

### 3. Access WordPress
```bash
Visit http://<your-EC2-public-IP> in your browser.
```