import json
import boto3
import os

def handler(event, context):

    secret_arn = os.environ['SECRET_ARN']

    client = boto3.client('secretsmanager')

    response = client.get_secret_value(
        SecretId=secret_arn
    )

    secret = json.loads(response['SecretString'])

    return {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Secret retrieved successfully',
            'username': secret['username']
        })
    }