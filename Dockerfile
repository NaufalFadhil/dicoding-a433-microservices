# Menggunakan Node.js v14 berbasis Alpine Linux sebagai base image
FROM node:14-alpine

# Menentukan direktori kerja di dalam container
WORKDIR /app

# Menyalin semua file dari direktori lokal ke direktori kerja di dalam container
COPY . /app

# Menentukan environment variable untuk Node.js dan database host
ENV NODE_ENV=production DB_HOST=item-db

# Menjalankan perintah untuk menginstal dependensi dan membangun aplikasi
RUN npm install --production --unsafe-perm && npm run build

# Menentukan port yang akan diekspos oleh container
EXPOSE 8080

# Menentukan perintah yang akan dijalankan saat container dijalankan
CMD ["npm", "start"]
