FROM python:3.9

RUN useradd -m -u 1000 user
USER user
ENV PATH="/home/user/.local/bin:$PATH"

WORKDIR /app

COPY --chown=user ./requirements.txt requirements.txt
RUN pip install --no-cache-dir --upgrade -r requirements.txt

COPY --chown=user . /app
CMD ["gunicorn", "app:app", "-b", "0.0.0.0:7860"]

# # Use official Python image
# FROM python:3.10-slim

# # Set working directory
# WORKDIR /app

# # Install dependencies
# COPY requirements.txt .
# RUN pip install --no-cache-dir -r requirements.txt

# # Copy app files
# COPY . .

# # Expose port
# EXPOSE 7860

# # Run with gunicorn
# CMD ["gunicorn", "-b", "0.0.0.0:7860", "app:app"]
