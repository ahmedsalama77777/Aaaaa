FROM node:20-alpine

WORKDIR /app

# نسخ ملفات الحزم أولاً للاستفادة من كاش البناء في SnapDeploy
COPY package*.json ./
RUN npm install --omit=dev && npm cache clean --force

# نسخ باقي ملفات البوت
COPY . .

# تحديد سقف الذاكرة ليشتغل بسلاسة داخل باقة 512MB RAM
ENV NODE_ENV=production
ENV NODE_OPTIONS="--max-old-space-size=384"
ENV PORT=3000

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD wget -qO- http://127.0.0.1:3000/health || exit 1

CMD ["npm", "start"]
