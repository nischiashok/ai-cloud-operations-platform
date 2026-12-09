import logging
import os
from dotenv import load_dotenv

from fastapi import FastAPI, Response, HTTPException
from prometheus_client import Counter, generate_latest, CONTENT_TYPE_LATEST

load_dotenv()

APP_NAME = os.getenv("APP_NAME")
APP_ENV = os.getenv("APP_ENV")
APP_VERSION = os.getenv("APP_VERSION")

logging.basicConfig(
    filename="logs/app.log",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)
logger = logging.getLogger(__name__)

app = FastAPI(
    title=APP_NAME,
    version=APP_VERSION
)

REQUEST_COUNT = Counter(
    "app_requests_total",
    "Total number of application requests"
)

ERROR_COUNT = Counter(
    "app_errors_total",
    "Total number of application errors"
)

@app.get("/")
def home():
    REQUEST_COUNT.inc()
    logger.info("Home endpoint accessed")

    return {"message": "AI Cloud Operations Platform is running"}


@app.get("/health")
def health_check():
    REQUEST_COUNT.inc()
    logger.info("Health check performed")

    return {
        "status": "healthy",
        "service": "AI Cloud Operations Platform"
    }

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

@app.get("/metrics")
def metrics():
    logger.info("Prometheus metrics requested")

    return Response(
        content=generate_latest(),
        media_type=CONTENT_TYPE_LATEST
    )
