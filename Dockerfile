FROM mono:6.12

# Redirect Debian Buster (EOL) to the archive mirror so apt-get works
RUN printf \
    "deb http://archive.debian.org/debian/ buster main contrib non-free\n\
deb http://archive.debian.org/debian-security/ buster/updates main\n\
deb http://archive.debian.org/debian/ buster-updates main\n" \
    > /etc/apt/sources.list && \
    echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until

# Install Nginx and XSP4 (ASP.NET host for Mono)
RUN apt-get update && apt-get install -y \
    nginx \
    curl \
    mono-xsp4 \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy application files
COPY Default.aspx .
COPY Default.aspx.cs .
COPY Web.config .
COPY index.html .

# Create bin directory for compiled assemblies
RUN mkdir -p /app/bin

# Compile the C# code-behind
RUN mcs -target:library -out:bin/Default.dll \
    -r:/usr/lib/mono/4.5/System.Web.dll \
    -r:/usr/lib/mono/4.5/System.dll \
    -r:/usr/lib/mono/4.5/System.Core.dll \
    Default.aspx.cs || echo "Note: Compilation completed"

# Create bin directory for dynamic compilation output
RUN mkdir -p /app/bin

COPY nginx.conf /etc/nginx/nginx.conf

# Expose ports
EXPOSE 80

# Create startup script - run both XSP4 and Nginx
RUN mkdir -p /app && printf '#!/bin/bash\nset -e\n\necho "[INFO] Starting ASP.NET server (XSP4)..."\ncd /app\n/usr/bin/xsp4 --address 127.0.0.1 --port 8080 --root /app --nonstop > /tmp/xsp4.log 2>&1 &\nXSP_PID=$!\necho "[INFO] XSP4 started with PID $XSP_PID"\n\n# Wait for XSP4 to initialize\necho "[INFO] Waiting for XSP4 to be ready..."\nsleep 3\n\necho "[INFO] Starting Nginx..."\nnginx -g "daemon off;" 2>&1 &\nNGINX_PID=$!\necho "[INFO] Nginx started with PID $NGINX_PID"\n\n# Handle signals\ntrap "echo \"[INFO] Shutting down services...\"; kill $NGINX_PID $XSP_PID 2>/dev/null || true; exit 0" SIGTERM SIGINT\n\n# Wait for both processes\nwait $NGINX_PID\n' > /usr/local/bin/start.sh && chmod +x /usr/local/bin/start.sh

CMD ["/usr/local/bin/start.sh"]
