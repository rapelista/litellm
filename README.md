# LiteLLM Configuration

Ini adalah repositori untuk konfigurasi LiteLLM dengan Google Vertex AI.

## Cara Setup

1. **Siapkan Environment Variables**
   Salin `.env.example` menjadi `.env` lalu masukkan key buatanmu:
   ```bash
   cp .env.example .env
   ```
   Isi `LITELLM_MASTER_KEY` dan `LITELLM_SALT_KEY` di dalam file `.env`.

2. **Kredensial Google Cloud**
   Pastikan kamu memiliki file kredensial Service Account GCP, simpan di folder ini dengan nama `google-auth.json`.
   *(Catatan: File ini sudah diabaikan di `.gitignore` demi keamanan).*

3. **Jalankan Service**
   Gunakan Docker Compose untuk menjalankan LiteLLM:
   ```bash
   docker-compose up -d
   ```

4. **Testing**
   Gunakan script bawaan untuk mengetes endpoint (pastikan ada LITELLM_MASTER_KEY di `.env`):
   ```bash
   ./scripts/test.sh
   ```
