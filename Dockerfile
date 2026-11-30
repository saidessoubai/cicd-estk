# Image Python sghira o n9iya
FROM python:3.12-slim

# Fin ghadi n-khedmo dakhel container
WORKDIR /app

# Copyi requirements lowel bach Docker y-sta3mel cache
COPY app/requirements.txt .

# Installi Flask nichan, bla --user, bla builder
# Hna l'fix - Flask ghadi y-t-installa f blassa li Python kay-3refha
RUN pip install --no-cache-dir -r requirements.txt

# Copyi l-code dyal l'app
COPY app/ ./app/

# 7el port 5000
EXPOSE 5000

# Ch3el Flask
CMD ["python", "app/app.py"]