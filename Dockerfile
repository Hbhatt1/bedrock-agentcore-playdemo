# Use Python 3.10 base image for ARM64
FROM public.ecr.aws/lambda/python:3.10-arm64

# Set working directory
WORKDIR /var/task

# Copy project files
COPY src/ ./
COPY pyproject.toml ./

# Install dependencies
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -e .

# Set the entrypoint for the Lambda function
# The handler should be in the format: module.handler_function
CMD ["main.app"]