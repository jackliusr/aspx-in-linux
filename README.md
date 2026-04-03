# ASP.NET Todo List Application with Mono & Nginx

A simple, lightweight todo list web application built with ASP.NET and running on Mono with Nginx as a reverse proxy inside Docker.

## Features

- ✅ Add todo items
- ❌ Delete todo items
- 📦 Mono runtime support
- 🔄 Nginx reverse proxy
- 🐳 Docker container ready
- 📱 Responsive UI

## Prerequisites

- Docker
- Docker Compose
- (Optional) .NET/Mono for local development

## Quick Start

### Building and Running

1. Navigate to the project directory:
```bash
cd /home/jackl/prjs/aspx-in-linux
```

2. Build and start the application:
```bash
docker-compose up --build
```

3. Open your browser and go to:
```
http://localhost
```

## Architecture

### Components

1. **Nginx** - Reverse proxy and web server (Port 80)
2. **Mono XSP Server** - ASP.NET runtime (Port 8080, internal only)
3. **ASP.NET Application** - Todo list web application

### File Structure

```
aspx-in-linux/
├── Default.aspx           # ASP.NET markup/UI
├── Default.aspx.cs        # C# code-behind
├── Web.config             # ASP.NET configuration
├── Dockerfile             # Container definition
├── docker-compose.yml     # Docker orchestration
├── nginx.conf             # Nginx configuration
├── .dockerignore          # Docker ignore file
└── README.md              # Project documentation
```

## How It Works

1. Docker builds two stages:
   - **Build stage**: Compiles C# code
   - **Runtime stage**: Lean Debian image with Mono and Nginx

2. Application startup:
   - Nginx starts as the primary web server (Port 80)
   - Mono XSP4 runs the ASP.NET application (Port 8080)
   - Nginx proxies requests to the Mono backend

3. Request flow:
   ```
   Browser → Nginx (Port 80) → Mono XSP (Port 8080) → ASP.NET App
   ```

## Development

### Local Modifications

Since the container mounts the local directory, you can modify files and they'll be reflected:

```bash
# Edit files locally
# Refresh your browser - changes are visible

# For code changes, restart the container
docker-compose restart
```

### Building Locally (without Docker)

```bash
# Compile with Mono compiler
mcs -target:library -out:Default.dll Default.aspx.cs

# Run with XSP4
mono xsp4.exe --address 127.0.0.1 --port 8080
```

## Container Commands

### Start the application
```bash
docker-compose up
```

### Start in background
```bash
docker-compose up -d
```

### Stop the application
```bash
docker-compose down
```

### View logs
```bash
docker-compose logs -f
```

### Rebuild without cache
```bash
docker-compose up --build --no-cache
```

## Accessing the Application

- **Web App**: http://localhost
- **Nginx Status** (if configured): http://localhost/nginx_status

## Troubleshooting

### Port 80 already in use
Change the port in `docker-compose.yml`:
```yaml
ports:
  - "8000:80"  # Access at http://localhost:8000
```

### Container won't start
Check logs:
```bash
docker-compose logs -f
```

### Changes not reflecting
- Restart the container: `docker-compose restart`
- Clear browser cache
- Rebuild: `docker-compose up --build`

## Performance Notes

- Nginx runs as the primary server for optimal performance
- Mono XSP4 handles ASP.NET processing
- Static files are cached by Nginx
- Gzip compression enabled

## Security Considerations

For production deployment:
- Add HTTPS/SSL configuration
- Implement authentication
- Use a non-root user in Dockerfile
- Add input validation
- Keep Mono and Nginx updated

## License

Open source - Feel free to use and modify

## Support

For issues or improvements, check the logs and ensure:
- Docker is installed and running
- No port conflicts (especially port 80)
- Sufficient disk space for building
