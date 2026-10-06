"""Verify and acknowledge Google Play subscriptions using the Publisher API."""

import json
from datetime import UTC, datetime
from urllib.parse import quote

import google.auth
from google.auth.transport.requests import AuthorizedSession
from google.auth.transport.requests import Request
from google.oauth2 import id_token
from google.oauth2 import service_account

from app.core.config import Settings

ANDROID_PUBLISHER_SCOPE = "https://www.googleapis.com/auth/androidpublisher"
ANDROID_PUBLISHER_API = "https://androidpublisher.googleapis.com/androidpublisher/v3"


class PlayBillingUnavailable(Exception):
    pass


class InvalidPlayPurchase(Exception):
    pass


def verify_pubsub_push_token(token: str, *, audience: str, service_account_email: str) -> bool:
    claims = id_token.verify_oauth2_token(token, Request(), audience=audience)
    return (
        claims.get("email") == service_account_email
        and claims.get("email_verified") is True
    )


def is_play_billing_configured(settings: Settings) -> bool:
    return bool(
        settings.google_play_service_account_json.strip()
        and settings.google_play_account_binding_secret.strip()
        and settings.google_play_pubsub_audience.strip()
        and settings.google_play_pubsub_service_account_email.strip()
    )


def fetch_subscription_purchase(purchase_token: str, settings: Settings) -> dict:
    """Fetch current purchase state for a verified RTDN notification."""
    if not is_play_billing_configured(settings):
        raise PlayBillingUnavailable("Google Play verification is not configured")
    try:
        service_account_info = json.loads(settings.google_play_service_account_json)
        credentials = service_account.Credentials.from_service_account_info(
            service_account_info,
            scopes=[ANDROID_PUBLISHER_SCOPE],
        )
    except (ValueError, TypeError, KeyError) as exc:
        raise PlayBillingUnavailable("Google Play service credentials are invalid") from exc
    package_name = quote(settings.google_play_package_name, safe="")
    token_path = quote(purchase_token, safe="")
    url = (
        f"{ANDROID_PUBLISHER_API}/applications/{package_name}/purchases/"
        f"subscriptionsv2/tokens/{token_path}"
    )
    session = AuthorizedSession(credentials)
    try:
        response = session.get(url, timeout=20)
        response.raise_for_status()
        return response.json()
    except Exception as exc:
        raise PlayBillingUnavailable("Google Play purchase lookup failed") from exc
    finally:
        session.close()


def verify_and_acknowledge_subscription(
    purchase_token: str,
    *,
    settings: Settings,
    expected_product_id: str,
    expected_base_plan_id: str,
    expected_account_id: str,
) -> dict[str, str | None]:
    """Verify purchase server-side; only return after Play reports it as entitled."""
    if not is_play_billing_configured(settings):
        raise PlayBillingUnavailable("Google Play verification is not configured")

    try:
        service_account_info = json.loads(settings.google_play_service_account_json)
        credentials = service_account.Credentials.from_service_account_info(
            service_account_info,
            scopes=[ANDROID_PUBLISHER_SCOPE],
        )
    except (ValueError, TypeError, KeyError) as exc:
        raise PlayBillingUnavailable("Google Play service credentials are invalid") from exc

    package_name = quote(settings.google_play_package_name, safe="")
    token_path = quote(purchase_token, safe="")
    url = (
        f"{ANDROID_PUBLISHER_API}/applications/{package_name}/purchases/"
        f"subscriptionsv2/tokens/{token_path}"
    )
    session = AuthorizedSession(credentials)
    try:
        response = session.get(url, timeout=20)
        if response.status_code in (400, 404, 410):
            raise InvalidPlayPurchase("Google Play did not recognize this purchase")
        response.raise_for_status()
        purchase = response.json()
        line_item = next(
            (
                item
                for item in purchase.get("lineItems", [])
                if item.get("productId") == expected_product_id
                and item.get("offerDetails", {}).get("basePlanId") == expected_base_plan_id
            ),
            None,
        )
        if line_item is None:
            raise InvalidPlayPurchase("Purchase does not match the YakurtLife Pro plan")

        identifiers = purchase.get("externalAccountIdentifiers") or {}
        purchase_account_id = identifiers.get("obfuscatedExternalAccountId")
        if purchase_account_id != expected_account_id:
            raise InvalidPlayPurchase("Purchase is not linked to this YakurtLife account")

        state = purchase.get("subscriptionState", "")
        expires_at = line_item.get("expiryTime")
        if state not in {
            "SUBSCRIPTION_STATE_ACTIVE",
            "SUBSCRIPTION_STATE_IN_GRACE_PERIOD",
            "SUBSCRIPTION_STATE_CANCELED",
        }:
            raise InvalidPlayPurchase("Subscription is not active")
        if not expires_at or datetime.fromisoformat(expires_at.replace("Z", "+00:00")) <= datetime.now(UTC):
            raise InvalidPlayPurchase("Subscription has expired")

        if purchase.get("acknowledgementState") == "ACKNOWLEDGEMENT_STATE_PENDING":
            acknowledge_url = (
                f"{ANDROID_PUBLISHER_API}/applications/{package_name}/purchases/"
                f"subscriptions/{quote(expected_product_id, safe='')}/tokens/"
                f"{token_path}:acknowledge"
            )
            acknowledged = session.post(
                acknowledge_url,
                json={},
                timeout=20,
            )
            acknowledged.raise_for_status()

        return {
            "status": {
                "SUBSCRIPTION_STATE_ACTIVE": "active",
                "SUBSCRIPTION_STATE_IN_GRACE_PERIOD": "grace_period",
                "SUBSCRIPTION_STATE_CANCELED": "canceled",
            }[state],
            "expires_at": expires_at,
            "product_id": expected_product_id,
        }
    except InvalidPlayPurchase:
        raise
    except google.auth.exceptions.GoogleAuthError as exc:
        raise PlayBillingUnavailable("Google Play credentials could not authorize requests") from exc
    except Exception as exc:
        # Do not expose purchase tokens, credential contents, or upstream response bodies.
        raise PlayBillingUnavailable("Google Play purchase verification failed") from exc
    finally:
        session.close()
