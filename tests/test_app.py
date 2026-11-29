from app.app import app
def test_home():
    c = app.test_client()
    r = c.get("/")
    assert r.status_code == 200
    assert r.json["status"] == "OK"
def test_health():
    c = app.test_client()
    assert c.get("/health").status_code == 200
