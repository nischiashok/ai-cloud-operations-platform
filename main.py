import logging
import os

from pathlib import Path
from dotenv import load_dotenv

from fastapi import FastAPI, Response, HTTPException
from prometheus_client import Counter, generate_latest, CONTENT_TYPE_LATEST

# Load environment variables
load_dotenv()

APP_NAME = os.getenv("APP_NAME", "Cloud Operations Platform")
APP_ENV = os.getenv("APP_ENV", "development")
APP_VERSION = os.getenv("APP_VERSION", "1.0.0")

# Create logs directory
Path("logs").mkdir(exist_ok=True)

# Configure logging
logging.basicConfig(
    filename="logs/app.log",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

logger = logging.getLogger(__name__)

# Create FastAPI application
app = FastAPI(
    title=APP_NAME,
    version=APP_VERSION
)

# Create Prometheus counters
REQUEST_COUNT = Counter(
    "app_requests_total",
    "Total number of application requests"
)

ERROR_COUNT = Counter(
    "app_errors_total",
    "Total number of application errors"
)


# Home endpoint
@app.get("/")
def home():
    REQUEST_COUNT.inc()
    logger.info("Home endpoint accessed")

    return {"message": f"{APP_NAME} is running"}


# Health endpoint
@app.get("/health")
def health_check():
    REQUEST_COUNT.inc()
    logger.info("Health check performed")

    return {
        "status": "healthy",
        "service": APP_NAME
    }


# Error testing endpoint
@app.get("/test-error")
def test_error():
    try:
        result = 10 / 0
        return {"result": result}

    except ZeroDivisionError:
        ERROR_COUNT.inc()
        logger.error("Division by zero error occurred")

        raise HTTPException(
            status_code=500,
            detail="Internal server error occurred"
        )


# Prometheus metrics endpoint
@app.get("/metrics")
def metrics():
    logger.info("Prometheus metrics requested")

    return Response(
        content=generate_latest(),
        media_type=CONTENT_TYPE_LATEST
    )
