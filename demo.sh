#!/bin/bash

# GenieACS Demo Script
# Simple commands to start/stop GenieACS server for demonstrations

export PATH="/opt/homebrew/bin:$PATH"
cd "$(dirname "$0")"

case "$1" in
    start)
        echo "🚀 Starting GenieACS Demo Server..."
        pkill -f genieacs 2>/dev/null || true
        sleep 1
        
        echo "Starting services..."
        ./dist/bin/genieacs-ui --ui-jwt-secret mysecretkey &
        ./dist/bin/genieacs-cwmp &
        ./dist/bin/genieacs-nbi &
        ./dist/bin/genieacs-fs &
        
        sleep 3
        echo ""
        echo "✅ GenieACS Demo Server is ready!"
        echo "📱 Web Interface: http://localhost:3000"
        echo "🔧 CWMP Server: http://localhost:7547"
        echo "🌐 NBI API: http://localhost:7557"
        echo "📁 File Server: http://localhost:7567"
        echo ""
        echo "💡 To stop: ./demo.sh stop"
        ;;
        
    stop)
        echo "🛑 Stopping GenieACS services..."
        pkill -f genieacs
        echo "✅ All services stopped"
        ;;
        
    restart)
        echo "🔄 Restarting GenieACS Demo Server..."
        $0 stop
        sleep 2
        $0 start
        ;;
        
    status)
        echo "📊 GenieACS Service Status:"
        echo ""
        
        if curl -s http://localhost:3000 > /dev/null 2>&1; then
            echo "✅ UI (3000): Running"
        else
            echo "❌ UI (3000): Not running"
        fi
        
        if curl -s http://localhost:7547 > /dev/null 2>&1; then
            echo "✅ CWMP (7547): Running"  
        else
            echo "❌ CWMP (7547): Not running"
        fi
        
        if curl -s http://localhost:7557 > /dev/null 2>&1; then
            echo "✅ NBI (7557): Running"
        else
            echo "❌ NBI (7557): Not running"
        fi
        
        if curl -s http://localhost:7567 > /dev/null 2>&1; then
            echo "✅ File Server (7567): Running"
        else
            echo "❌ File Server (7567): Not running"
        fi
        ;;
        
    *)
        echo "🎯 GenieACS Demo Commands:"
        echo ""
        echo "  ./demo.sh start    - Start GenieACS demo server"
        echo "  ./demo.sh stop     - Stop all GenieACS services"  
        echo "  ./demo.sh restart  - Restart GenieACS demo server"
        echo "  ./demo.sh status   - Check service status"
        echo ""
        echo "📖 Quick Demo Setup:"
        echo "  1. ./demo.sh start"
        echo "  2. Open http://localhost:3000 in browser"
        echo "  3. Connect your TR-069 device to http://YOUR_IP:7547"
        echo ""
        ;;
esac