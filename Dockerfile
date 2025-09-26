FROM node:18-alpine


LABEL description="HuellitasFelices - API REST con arquitectura MVC"

# Se crea directorio de trabajo
WORKDIR /usr/src/app

# Se crea usuario no-root para seguridad
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001


COPY package*.json ./

# Instalar dependencias de producción
RUN npm ci --only=production && \
    npm cache clean --force


COPY --chown=nodejs:nodejs . .

# Cambiar a usuario no-root
USER nodejs


EXPOSE ${PORT:-3000}


CMD ["npm", "start"]