# Base image provided by AWS for Lambda
FROM public.ecr.aws/lambda/python:3.9

# Copy function code
COPY app.py ${LAMBDA_TASK_ROOT}
COPY requirements.txt  .

# Install dependencies
RUN pip install -r requirements.txt --target "${LAMBDA_TASK_ROOT}"

# Command to run your Lambda handler
CMD ["app.lambda_handler"]
