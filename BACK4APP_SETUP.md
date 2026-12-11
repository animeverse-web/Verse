# Back4app Containers par deploy

1. Is folder ki files GitHub repo me daalo (maihn.py mat daalna, .env mat daalna).
2. containers.back4app.com -> New App -> Container as a Service -> repo connect, branch main.
3. Port = 8000, plan = Free.
4. Environment Variables: .env.example ke sab naam bharo (ORIGIN_URL abhi khaali).
5. Deploy. Milne wala URL (https://xxxx.b4a.run) ORIGIN_URL me daalo, redeploy.
   Bot start par ye URL Firebase `stream_origin` me likh deta hai, Worker wahin se padhta hai.
6. Telegram par /status bhejo, aur browser me URL kholo ("AnimeVerse Stream Server" dikhna chahiye).

## Free tier (256MB RAM) tips
- Default env Dockerfile me low-RAM wale hain: PYRO_TRANSMISSIONS=3, STREAM_POOL=3, VIDEO_INFO=0, AUTO_CONVERT=0.
- Log me "Killed"/restart dikhe to PYRO_TRANSMISSIONS=2, PREFETCH=1 karo.
- ffmpeg chahiye ho to (512MB+ RAM par): build arg INSTALL_FFMPEG=1, aur VIDEO_INFO=1, AUTO_CONVERT=1.
- Video stream isi container se guzarti hai, to bandwidth (100GB) viewers ke hisaab se khatam hoti hai.
- start.sh / cloudflared yahan nahi chahiye; wo sirf bina public URL wale host (GitHub Actions, VPS) ke liye hai.
