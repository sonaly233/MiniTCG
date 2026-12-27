FROM mono:6.12
WORKDIR /app
COPY server_src.zip /app/server_src.zip
RUN apt-get update && apt-get install -y --no-install-recommends unzip && rm -rf /var/lib/apt/lists/* \
    && unzip -o /app/server_src.zip -d /app/src \
    && mcs -nologo -codepage:65001 -optimize+ -r:System.Web.Extensions.dll -out:/app/MiniTCGServer.exe /app/src/Core/*.cs /app/src/Server/*.cs
ENV PORT=10000
EXPOSE 10000
CMD ["mono", "/app/MiniTCGServer.exe"]
