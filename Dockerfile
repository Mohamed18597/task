FROM node:18-alpine

WORKDIR /app

# نسخ الحزم
COPY package.json ./

# تثبيت Prisma
RUN npm install

# نسخ باقي الملفات
COPY . .

# توليد Prisma Client
RUN npx prisma generate

# إنشاء مجلد قاعدة البيانات
RUN mkdir -p /app/db

# البورت
EXPOSE 10000

ENV NODE_ENV=production
ENV PORT=10000
ENV HOSTNAME=0.0.0.0

CMD ["node", "server.js"]
