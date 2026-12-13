import json
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "visitor_counter"))

import handler  # noqa: E402


class FakeTable:
    def __init__(self, start=0, fail=False):
        self.count = start
        self.fail = fail

    def update_item(self, **kwargs):
        if self.fail:
            raise RuntimeError("dynamo down")
        assert kwargs["Key"] == {"id": "site"}
        self.count += 1
        return {"Attributes": {"visits": self.count}}


def test_increment_adds_one():
    assert handler.increment(FakeTable(start=41)) == 42


def test_handler_returns_count(monkeypatch):
    monkeypatch.setattr(handler, "get_table", lambda: FakeTable(start=6))
    resp = handler.lambda_handler({}, None)
    assert resp["statusCode"] == 200
    assert json.loads(resp["body"]) == {"visits": 7}
    assert "Access-Control-Allow-Origin" in resp["headers"]


def test_handler_survives_db_failure(monkeypatch):
    monkeypatch.setattr(handler, "get_table", lambda: FakeTable(fail=True))
    resp = handler.lambda_handler({}, None)
    assert resp["statusCode"] == 500
    assert "error" in json.loads(resp["body"])
