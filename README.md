# GenieACS - TR-069 Auto Configuration Server

GenieACS is a high-performance Auto Configuration Server (ACS) for remote management of TR-069 enabled devices. It provides a declarative and fault-tolerant configuration engine for automating complex provisioning scenarios at scale, capable of handling hundreds of thousands to millions of concurrent devices.

## 🚀 Quick Start for Beginners

### Prerequisites

Before you begin, ensure you have the following installed:

1. **Node.js** (version 18+ recommended)
   - **macOS**: `brew install node`
   - **Ubuntu/Debian**: 
     ```bash
     curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
     sudo apt-get install -y nodejs
     ```
   - **CentOS/RHEL/Fedora**: 
     ```bash
     sudo dnf install nodejs npm
     # or for older versions: sudo yum install nodejs npm
     ```
   - **Arch Linux**: `sudo pacman -S nodejs npm`
   - **Windows**: Download from [nodejs.org](https://nodejs.org/)

2. **MongoDB** (version 4.4+)
   - **macOS**: `brew install mongodb-community`
   - **Ubuntu/Debian**: 
     ```bash
     wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -
     echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-6.0.list
     sudo apt-get update
     sudo apt-get install -y mongodb-org
     sudo systemctl start mongod
     sudo systemctl enable mongod
     ```
   - **CentOS/RHEL/Fedora**: 
     ```bash
     sudo dnf install mongodb-org
     # or: sudo yum install mongodb-org
     sudo systemctl start mongod
     sudo systemctl enable mongod
     ```
   - **Arch Linux**: `sudo pacman -S mongodb`
   - **Windows**: Download from [mongodb.com](https://www.mongodb.com/try/download/community)

3. **Git** (to clone this repository)
   - Most systems have this pre-installed
   - If not: [git-scm.com](https://git-scm.com/downloads)

### 📦 Installation

1. **Clone this repository:**
   ```bash
   git clone https://github.com/abhiramjalumuri/geneiacs.git
   cd geneiacs
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Build GenieACS:**
   ```bash
   npm run build
   ```

### 🎯 Running GenieACS (3 Easy Ways)

#### Method 1: One-Command Demo (Recommended for Testing)
```bash
# Start all services with status display
./demo.sh start

# Check service status
./demo.sh status

# Stop all services
./demo.sh stop

# Restart all services
./demo.sh restart
```

#### Method 2: Using npm Scripts
```bash
# Start all services
npm run demo

# Stop all services  
npm run stop

# Restart all services
npm run restart
```

#### Method 3: Manual Service Control
```bash
# Stop any running services first
pkill -f genieacs

# Start each service individually
./dist/bin/genieacs-ui --ui-jwt-secret mysecretkey &
./dist/bin/genieacs-cwmp &
./dist/bin/genieacs-nbi &
./dist/bin/genieacs-fs &
```

### 🌐 Access GenieACS

Once started, GenieACS will be available at:

- **🖥️ Web Interface**: http://localhost:3000
- **📡 TR-069 CWMP**: http://localhost:7547 (for devices)
- **🔌 NBI API**: http://localhost:7557 (REST API)
- **📁 File Server**: http://localhost:7567 (firmware/files)

### 📋 Service Details

| Service | Port | Purpose | Required |
|---------|------|---------|----------|
| **genieacs-ui** | 3000 | Web-based management interface | ✅ Yes |
| **genieacs-cwmp** | 7547 | TR-069 device communication | ✅ Yes |
| **genieacs-nbi** | 7557 | REST API for external integration | ⚡ Optional |
| **genieacs-fs** | 7567 | File server for firmware/configs | ⚡ Optional |

### 🔧 Connecting TR-069 Devices

To connect your TR-069 devices (routers, modems, etc.) to GenieACS:

1. **Find your GenieACS server IP:**
   ```bash
   # Get your local IP
   ifconfig | grep "inet " | grep -v 127.0.0.1
   ```

2. **Configure device ACS URL:**
   - In your device's TR-069 settings, set ACS URL to: `http://YOUR_IP:7547`
   - Example: `http://192.168.1.100:7547`

3. **Set authentication (if required):**
   - Username: `admin` (or as configured)
   - Password: `admin` (or as configured)

### 📱 First Time Setup

1. **Start GenieACS:**
   ```bash
   ./demo.sh start
   ```

2. **Open web interface:**
   - Navigate to http://localhost:3000
   - Complete the initial setup wizard
   - Create admin user credentials

3. **Connect a device:**
   - Configure your TR-069 device to point to your GenieACS server
   - Watch it appear in the GenieACS web interface

### 🐛 Troubleshooting

#### Services won't start
```bash
# Check if ports are already in use
lsof -i :3000 -i :7547 -i :7557 -i :7567

# Kill any conflicting processes
pkill -f genieacs
```

#### MongoDB not running
```bash
# Start MongoDB (macOS with Homebrew)
brew services start mongodb-community

# Start MongoDB (Linux - systemd)
sudo systemctl start mongod
sudo systemctl enable mongod  # Enable auto-start on boot

# Start MongoDB (Linux - older systems)
sudo service mongod start

# Check MongoDB status
sudo systemctl status mongod
```

#### Permission errors
```bash
# Make demo script executable
chmod +x demo.sh

# Fix npm permissions (if needed)
sudo chown -R $(whoami) ~/.npm
```

#### Node.js version issues
```bash
# Check Node.js version (should be 18+)
node --version

# Update Node.js if needed
# macOS: brew upgrade node
# Ubuntu/Debian: sudo apt update && sudo apt upgrade nodejs
# CentOS/RHEL/Fedora: sudo dnf update nodejs npm
# Arch Linux: sudo pacman -Syu nodejs npm
```

### 🔍 Monitoring Services

Check if all services are running:
```bash
# Using demo script
./demo.sh status

# Manual check
ps aux | grep genieacs
lsof -i :3000 -i :7547 -i :7557 -i :7567
```

### 📊 Demo Use Cases

1. **Device Management Demo:**
   - Start GenieACS: `./demo.sh start`
   - Connect a TR-069 device
   - Show device parameters in web interface
   - Perform GET/SET operations

2. **Mass Device Provisioning:**
   - Use genieacs-sim for multiple virtual devices
   - Demonstrate bulk configuration changes

3. **API Integration:**
   - Use NBI API endpoints
   - Show external system integration

### 🏗️ Development

For development and customization:

```bash
# Watch mode (rebuilds on changes)
npm run build -- --watch

# Run tests
npm test

# Lint code
npm run lint
```

### 🛠️ Advanced Configuration

- **Environment Variables**: Set in your shell or `.env` file
- **Database**: MongoDB connection settings
- **Clustering**: Multi-process configuration
- **SSL/TLS**: HTTPS setup for production

Refer to [GenieACS Documentation](https://docs.genieacs.com) for detailed configuration options.

### 📚 Additional Resources

- **Official Documentation**: [docs.genieacs.com](https://docs.genieacs.com)
- **Community Forum**: [forum.genieacs.com](https://forum.genieacs.com)
- **TR-069 Simulator**: [genieacs-sim](https://github.com/genieacs/genieacs-sim)
- **Commercial Support**: [genieacs.com/support](https://genieacs.com/support/)

### 🤝 Contributing

1. Fork this repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

### 📄 License

Copyright 2013-2021 GenieACS Inc. GenieACS is released under the [AGPLv3 license terms](https://raw.githubusercontent.com/genieacs/genieacs/master/LICENSE).

---

**Need help?** Check the troubleshooting section above or visit our [community forum](https://forum.genieacs.com) for support!
