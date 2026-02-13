# 1. On utilise Node.js pour construire et lancer React
FROM node:18-alpine

# 2. On définit le dossier de travail dans Docker
WORKDIR /app

# 3. On copie les fichiers de dépendances
COPY package*.json ./

# 4. On installe les bibliothèques
RUN npm install

# 5. On copie tout le reste de ton code
COPY . .

# 6. On expose le port 3000 (port par défaut de React)
EXPOSE 3000

# 7. On lance le serveur de développement
CMD ["npm", "start"]