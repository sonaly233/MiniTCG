FROM mono:6.12
WORKDIR /app
COPY MiniTCGServer.exe /app/MiniTCGServer.exe
ENV PORT=10000
EXPOSE 10000
CMD ["mono", "/app/MiniTCGServer.exe"]
