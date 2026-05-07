# Use the official n8n image
FROM n8nio/n8n:latest

# Use root to ensure we can create directories if needed, then switch back
USER root
RUN mkdir -p /home/node/.n8n && chown -R node:node /home/node/.n8n

# Switch back to the 'node' user for security
USER node

# Expose the default n8n port
EXPOSE 5678

# Set memory limits to help avoid OOM on Render Free (512MB)
ENV NODE_OPTIONS="--max-old-space-size=450"
