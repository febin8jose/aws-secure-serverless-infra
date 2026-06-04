import json
import boto3
import os
import logging

# Configure logging
logger = logging.getLogger()
logger.setLevel(logging.INFO)

def handler(event, context):

    logger.info("Lambda function started")

    try:
        secret_arn = os.environ['SECRET_ARN']

        logger.info(f"Fetching secret from Secrets Manager: {secret_arn}")

        client = boto3.client('secretsmanager')

        response = client.get_secret_value(
            SecretId=secret_arn
        )

        secret = json.loads(response['SecretString'])

        logger.info("Secret retrieved successfully")

        return {
            'statusCode': 200,
            'body': json.dumps({
                'message': 'Secret retrieved successfully',
                'username': secret['username']
            })
        }

    except Exception as e:

        logger.error(f"Error occurred: {str(e)}")

        return {
            'statusCode': 500,
            'body': json.dumps({
                'error': str(e)
            })
        }