# Boxing Round Timer

A simple, self-contained web application that functions as a boxing round timer with configurable round durations, visual indicators, and audio cues.

## Features

- **Configurable Round Durations**: Choose between 2-minute or 3-minute rounds
- **1-Minute Rest Periods**: Automatic rest periods between rounds
- **Visual Indicators**:
  - Green background during active rounds
  - Yellow background when 30 seconds remain in the round
  - Red background during rest periods
- **Audio Cues**:
  - Bell sound when rounds start and end
  - Three beeps when 30 seconds remain in the round
- **Simple Controls**: Start, Stop, and Reset buttons
- **Round Counter**: Tracks which round you're on
- **Responsive Design**: Works on desktop and mobile devices

## Quick Start

### Live Demo (GitHub Pages)

Access the live version at: **[https://mboylevt.github.io/boxing-timer/](https://mboylevt.github.io/boxing-timer/)**

No installation required - just click and start training!

### Using Docker Compose

1. Build and start the container:
```bash
docker-compose up -d
```

2. Access the timer at: `http://localhost:8080`

3. Stop the container:
```bash
docker-compose down
```

### Using Docker CLI

1. Build the image:
```bash
docker build -t boxing-timer .
```

2. Run the container:
```bash
docker run -d -p 8080:80 --name boxing-timer boxing-timer
```

3. Access the timer at: `http://localhost:8080`

4. Stop and remove the container:
```bash
docker stop boxing-timer
docker rm boxing-timer
```

### Without Docker

Simply open `index.html` in any modern web browser.

## Usage

1. **Select Round Duration**: Choose between 2 or 3 minute rounds using the dropdown
2. **Start Timer**: Click the "Start" button to begin
3. **Visual Feedback**:
   - Green background = Round in progress
   - Yellow background = 30 seconds left in round
   - Red background = Rest period
4. **Stop Timer**: Click "Stop" to pause
5. **Reset**: Click "Reset" to start over from Round 1

## Deployment Notes

### GitHub Pages Deployment

To deploy your own version to GitHub Pages:

1. **Fork or clone this repository**

2. **Push to your GitHub repository:**
```bash
git remote add origin git@github.com:YOUR_USERNAME/boxing-timer.git
git push -u origin main
```

3. **Enable GitHub Pages:**
   - Go to your repository on GitHub
   - Click **Settings** → **Pages**
   - Under "Source", select **Deploy from a branch**
   - Select branch: **main** and folder: **/ (root)**
   - Click **Save**

4. **Access your site:**
   - Your timer will be live at: `https://YOUR_USERNAME.github.io/boxing-timer/`
   - It may take a few minutes for the first deployment

No build process needed - GitHub Pages serves the static files directly!

### Docker Port Configuration

The default port mapping is `8080:80`. To use a different host port, modify:

**docker-compose.yml:**
```yaml
ports:
  - "YOUR_PORT:80"
```

**Docker CLI:**
```bash
docker run -d -p YOUR_PORT:80 --name boxing-timer boxing-timer
```

### Accessing from Other Devices

To access the timer from other devices on your network:
1. Find your server's IP address (e.g., `192.168.1.100`)
2. Access from any device: `http://192.168.1.100:8080`

### Reverse Proxy Setup

If using nginx or traefik as a reverse proxy:

**nginx example:**
```nginx
location /boxing-timer {
    proxy_pass http://localhost:8080;
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
}
```

## Architecture

- **Single HTML File**: Everything is self-contained (HTML, CSS, JavaScript)
- **No External Dependencies**: All code and assets are embedded
- **Web Audio API**: Sounds are generated programmatically (no audio files needed)
- **Lightweight Container**: Uses nginx:alpine base image (~25MB)
- **Stateless**: No backend or database required

## Browser Compatibility

Works with all modern browsers that support:
- ES6 JavaScript
- Web Audio API
- CSS3

Tested on:
- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- Mobile browsers (iOS Safari, Chrome Android)

## Customization

To modify the timer behavior, edit `index.html`:

### Change Default Round Duration
```javascript
this.roundDuration = 180; // Change to 120 for 2 minutes
```

### Change Rest Duration
```javascript
this.restDuration = 60; // Change to desired seconds
```

### Change Warning Time
```javascript
this.warningTime = 30; // When to play warning beeps
```

### Change Colors
Edit the CSS classes:
```css
body.round { background-color: #27ae60; }    /* Green */
body.warning { background-color: #f39c12; }  /* Yellow */
body.rest { background-color: #e74c3c; }     /* Red */
```

## Technical Details

- **Container Base**: nginx:alpine
- **Web Server**: nginx 1.25+
- **Container Size**: ~25MB
- **Memory Usage**: <10MB
- **CPU Usage**: Minimal (only during audio playback)

## Troubleshooting

### No Sound
- Ensure browser allows audio playback (some browsers block autoplay)
- Click anywhere on the page first to enable audio context
- Check browser console for errors

### Container Won't Start
```bash
# Check if port is already in use
netstat -an | grep 8080

# View container logs
docker logs boxing-timer
```

### Can't Access from Other Devices
- Verify firewall allows connections on port 8080
- Ensure devices are on same network
- Check server IP address is correct

## License

MIT License - Free to use and modify
