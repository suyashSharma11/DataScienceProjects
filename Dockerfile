FROM python:3.11-slim
#start with linux +python app

WORKDIR /app 
#app is current directory

COPY requirements.txt .

#install requirements
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN chmod +x start.sh

# Document both application ports
EXPOSE 8501 8000

# Start Streamlit (Must be on a single line)
# CMD ["streamlit", "run", "app.py", "--server.address=0.0.0.0", "--server.port=8501"]

# Start FastAPI in the background
# CMD ["uvicorn" "api:app" "--host 0.0.0.0" "--port 8000"

# Start both applications using the shell script
CMD ["./start.sh"]


#one issue with docker file is that it cannot have two cmd commands inside single file.
#we cannot have two different system
