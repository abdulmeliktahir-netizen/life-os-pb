FROM alpine:latest

# Download PocketBase directly from GitHub releases (Linux amd64)
RUN wget -q -O /pocketbase.zip \
    https://github.com/pocketbase/pocketbase/releases/download/v0.22.21/pocketbase_0.22.21_linux_amd64.zip \
    && unzip /pocketbase.zip -d / \
    && rm /pocketbase.zip \
    && chmod +x /pocketbase

EXPOSE 8090
CMD ["/pocketbase", "serve", "--http=0.0.0.0:8090"]