"""Visitor counter: adds one to the count and returns the new total."""
import json
import os

import boto3

TABLE_NAME = os.environ.get("TABLE_NAME", "portfolio-visits")
ALLOWED_ORIGIN = os.environ.get("ALLOWED_ORIGIN", "*")

_table = None


def get_table():
    global _table
    if _table is None:
        _table = boto3.resource("dynamodb").Table(TABLE_NAME)
    return _table


def increment(table, item_id="site"):
    resp = table.update_item(
        Key={"id": item_id},
        UpdateExpression="ADD visits :one",
        ExpressionAttributeValues={":one": 1},
        ReturnValues="UPDATED_NEW",
    )
    return int(resp["Attributes"]["visits"])


def lambda_handler(event, context):
    try:
        count = increment(get_table())
        status, body = 200, {"visits": count}
    except Exception:  # keep the page working even if the counter fails
        status, body = 500, {"error": "counter unavailable"}
    return {
        "statusCode": status,
        "headers": {
            "Content-Type": "application/json",
            "Access-Control-Allow-Origin": ALLOWED_ORIGIN,
        },
        "body": json.dumps(body),
    }
