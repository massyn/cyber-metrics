"""The dashboard's Flask app."""

from __future__ import annotations

from flask import Flask
from flask_talisman import Talisman
from flask_wtf import CSRFProtect

from web.charts import gauge_arc, gauge_point
from web.config import Config
from web.scorecard import slug

CDN = "https://cdn.jsdelivr.net"
CSP = {
    "default-src": "'self'",
    "script-src": ["'self'", CDN],
    "style-src": ["'self'", CDN],
    "img-src": ["'self'", "data:"],
}


def create_app(config: Config) -> Flask:
    app = Flask(__name__)
    app.config.from_object(config)
    CSRFProtect(app)
    # served over plain HTTP on the local machine; a proxy adds HTTPS when deployed
    Talisman(
        app,
        content_security_policy=CSP,
        content_security_policy_nonce_in=["script-src"],
        force_https=False,
        strict_transport_security=False,
        session_cookie_secure=False,
    )

    from web.routes import bp

    app.register_blueprint(bp)
    app.jinja_env.filters["slug"] = slug
    app.jinja_env.globals.update(gauge_arc=gauge_arc, gauge_point=gauge_point)
    return app
