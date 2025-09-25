# Utiliser une image Python officielle
FROM python:3.10-slim

# Définir le dossier de travail
WORKDIR /app

# Copier les fichiers de l'application
COPY requirements.txt requirements.txt
COPY app.py app.py

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# Exposer le port 5000 (utilisé par Flask)
EXPOSE 5000

# Lancer l'application
CMD ["python", "app.py"]
