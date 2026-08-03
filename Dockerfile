FROM python:3.13.11-slim
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/

WORKDIR /code
ENV PATH="/code/.venv/bin:$PATH"

COPY pyproject.toml .python-version uv.lock ./

COPY src ./src

COPY README.md ./

RUN uv sync --locked

# RUN pip install pandas pyarrow

COPY pipeline/pipeline.py .

ENTRYPOINT ["python", "pipeline.py"]