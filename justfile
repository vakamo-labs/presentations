set shell := ["bash", "-c"]

# Start local dev server and open in browser (optionally pass a presentation name)
open name="":
    python3 -m http.server 8571 & open http://localhost:8571/{{name}}

# Generate a QR code: just qr https://example.com qr-name
qr url name:
    python3 -c "import segno; qr = segno.make('{{url}}', error='h'); qr.save('{{name}}.svg', dark='#bcd4eb', light='#091f34', scale=4)"

# Stop the local server
stop:
    lsof -ti :8571 | xargs kill -9 2>/dev/null || true
