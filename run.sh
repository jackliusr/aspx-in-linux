#!/bin/bash
# Docker build and run script for ASP.NET Todo App

set -e  # Exit on error

PROJECT_NAME="aspx-todo-app"
DOCKER_IMAGE="aspx-todo:latest"

case "${1:-start}" in
  start)
    echo "🚀 Building and starting the Todo App..."
    docker comkpose up --build
    ;;
  
  start-bg)
    echo "🚀 Building and starting the Todo App (background)..."
    docker comkpose up --build -d
    echo "✅ App started in background"
    echo "📍 Access at: http://localhost"
    echo "To view logs: docker comkpose logs -f"
    ;;
  
  stop)
    echo "⛔ Stopping the Todo App..."
    docker comkpose down
    echo "✅ App stopped"
    ;;
  
  restart)
    echo "🔄 Restarting the Todo App..."
    docker comkpose restart
    echo "✅ App restarted"
    ;;
  
  logs)
    echo "📋 Showing logs..."
    docker comkpose logs -f
    ;;
  
  shell)
    echo "📦 Opening container shell..."
    docker comkpose exec todo-app /bin/bash
    ;;
  
  rebuild)
    echo "🔨 Rebuilding without cache..."
    docker comkpose up --build --no-cache
    ;;
  
  clean)
    echo "🧹 Cleaning up..."
    docker comkpose down -v
    echo "✅ Cleaned"
    ;;
  
  status)
    echo "📊 Container status:"
    docker comkpose ps
    ;;
  
  *)
    echo "Usage: $0 {start|start-bg|stop|restart|logs|shell|rebuild|clean|status}"
    echo ""
    echo "Commands:"
    echo "  start      - Build and start (foreground)"
    echo "  start-bg   - Build and start (background)"
    echo "  stop       - Stop the container"
    echo "  restart    - Restart the container"
    echo "  logs       - View container logs"
    echo "  shell      - Open container shell"
    echo "  rebuild    - Rebuild without cache"
    echo "  clean      - Remove all containers/volumes"
    echo "  status     - Show container status"
    exit 1
    ;;
esac
