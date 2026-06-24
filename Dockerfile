FROM itzg/minecraft-bedrock-server:latest

# Railway menyuntikkan variabel PORT secara otomatis untuk beberapa jenis service,
# tapi Bedrock butuh UDP, jadi kita tetap kontrol lewat SERVER_PORT di env vars Railway.
# Tidak ada langkah build tambahan yang diperlukan -- image dasar sudah menangani
# download binary Bedrock resmi dari Mojang saat container start.

# EULA wajib diisi TRUE lewat environment variable di Railway dashboard,
# bukan di-hardcode di sini, supaya kamu tetap yang menyetujui secara eksplisit.

# Volume /data dipakai untuk menyimpan world, server.properties, dan permissions.
VOLUME ["/data"]

EXPOSE 19132/udp
EXPOSE 19133/udp
