FROM nginx:alpine

# Remove default nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy built frontend files
COPY dist/ /usr/share/nginx/html/

# Expose port 3000
EXPOSE 3000

# Change nginx to listen on port 3000
RUN sed -i 's/80/3000/g' /etc/nginx/conf.d/default.conf

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
