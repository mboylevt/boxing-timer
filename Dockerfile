FROM nginx:alpine

# Copy the HTML and audio files to nginx's default serving directory
COPY index.html /usr/share/nginx/html/
COPY taco_bell_bong.mp3 /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

# nginx will start automatically with the default CMD from the base image
