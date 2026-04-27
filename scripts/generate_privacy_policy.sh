#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOCS_DIR="$ROOT_DIR/docs"

APP_NAME="${APP_NAME:-Template}"
SUPPORT_EMAIL="${SUPPORT_EMAIL:-sai.developer31@gmail.com}"
LAST_UPDATED_JST="$(TZ=Asia/Tokyo date '+%Y-%m-%d (JST)')"

mkdir -p "$DOCS_DIR"

cat >"$DOCS_DIR/privacy_policy_en.md" <<EOF
# Privacy Policy

Last updated: ${LAST_UPDATED_JST}

This Privacy Policy explains how **${APP_NAME}** ("the App", "we", "our", or "us") handles information when you use the App.

## 1. Information We May Collect

The App may collect or process the following categories of information, depending on your device settings and usage:

- Advertising identifiers (for example, IDFA on iOS or AAID on Android)
- Device and technical information (OS version, app version, language, screen size, crash logs)
- Ad interaction data (ad request, impression, click, reward callback events)
- Basic analytics and diagnostic information needed to improve app quality

We do not require account registration for this App.

## 2. How We Use Information

We use information for the following purposes:

- Serving and measuring ads
- Preventing fraud and abuse in ad delivery
- Improving app performance, stability, and UX
- Responding to inquiries and troubleshooting
- Fulfilling legal obligations

## 3. Third-Party Services

The App uses third-party services that may process data under their own privacy policies:

- Google AdMob (Google LLC) for advertising
- Apple App Tracking Transparency framework (iOS) for tracking permission handling

Please review each provider's policy for detailed handling rules.

## 4. Legal Bases and Regional Rights

Depending on your region, we process data in accordance with applicable laws, including:

- APPI (Japan)
- GDPR (EEA/UK, where applicable)
- CCPA/CPRA (California, where applicable)

Where required, you may have rights to request access, correction, deletion, restriction, or objection regarding your personal data.

## 5. Data Retention

We keep information only for as long as necessary to provide the App, maintain security, and satisfy legal requirements. Retention periods may vary by data type and third-party provider policy.

## 6. Children's Privacy

The App is not directed to children under the age required by applicable law in your jurisdiction. If you believe a child has provided personal information inappropriately, please contact us.

## 7. Security

We take reasonable measures to protect information. However, no method of transmission or storage is completely secure.

## 8. Changes to This Policy

We may update this Privacy Policy from time to time. Material changes will be reflected by updating the "Last updated" date on this page.

## 9. Contact

For privacy-related questions, contact:

- Email: ${SUPPORT_EMAIL}
EOF

cat >"$DOCS_DIR/privacy_policy_en.html" <<EOF
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Privacy Policy - ${APP_NAME}</title>
    <style>
      body {
        margin: 0;
        background: #f7f7fb;
        color: #1f2937;
        font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Noto Sans", Arial, sans-serif;
        line-height: 1.6;
      }
      main {
        max-width: 860px;
        margin: 24px auto;
        padding: 24px;
        background: #ffffff;
        border: 1px solid #e5e7eb;
        border-radius: 12px;
      }
      h1, h2 { line-height: 1.3; }
      h1 { margin-top: 0; }
      ul { padding-left: 20px; }
    </style>
  </head>
  <body>
    <main>
      <h1>Privacy Policy</h1>
      <p><strong>Last updated:</strong> ${LAST_UPDATED_JST}</p>
      <p>
        This Privacy Policy explains how <strong>${APP_NAME}</strong> ("the App", "we", "our", or "us")
        handles information when you use the App.
      </p>

      <h2>1. Information We May Collect</h2>
      <p>
        The App may collect or process the following categories of information, depending on your device
        settings and usage:
      </p>
      <ul>
        <li>Advertising identifiers (for example, IDFA on iOS or AAID on Android)</li>
        <li>Device and technical information (OS version, app version, language, screen size, crash logs)</li>
        <li>Ad interaction data (ad request, impression, click, reward callback events)</li>
        <li>Basic analytics and diagnostic information needed to improve app quality</li>
      </ul>
      <p>We do not require account registration for this App.</p>

      <h2>2. How We Use Information</h2>
      <ul>
        <li>Serving and measuring ads</li>
        <li>Preventing fraud and abuse in ad delivery</li>
        <li>Improving app performance, stability, and UX</li>
        <li>Responding to inquiries and troubleshooting</li>
        <li>Fulfilling legal obligations</li>
      </ul>

      <h2>3. Third-Party Services</h2>
      <ul>
        <li>Google AdMob (Google LLC) for advertising</li>
        <li>Apple App Tracking Transparency framework (iOS) for tracking permission handling</li>
      </ul>

      <h2>4. Legal Bases and Regional Rights</h2>
      <p>
        Depending on your region, we process data in accordance with applicable laws, including APPI (Japan),
        GDPR (EEA/UK, where applicable), and CCPA/CPRA (California, where applicable).
      </p>

      <h2>5. Data Retention</h2>
      <p>
        We keep information only for as long as necessary to provide the App, maintain security, and satisfy
        legal requirements.
      </p>

      <h2>6. Children's Privacy</h2>
      <p>
        The App is not directed to children under the age required by applicable law in your jurisdiction.
      </p>

      <h2>7. Security</h2>
      <p>
        We take reasonable measures to protect information. However, no method of transmission or storage is
        completely secure.
      </p>

      <h2>8. Changes to This Policy</h2>
      <p>
        We may update this Privacy Policy from time to time. Material changes will be reflected by updating
        the "Last updated" date on this page.
      </p>

      <h2>9. Contact</h2>
      <ul>
        <li>Email: ${SUPPORT_EMAIL}</li>
      </ul>
    </main>
  </body>
</html>
EOF

cat >"$DOCS_DIR/index.html" <<EOF
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta http-equiv="refresh" content="0; url=./privacy_policy_en.html" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>${APP_NAME} Privacy Policy</title>
  </head>
  <body>
    <p>Redirecting to <a href="./privacy_policy_en.html">Privacy Policy</a>...</p>
  </body>
</html>
EOF

echo "Generated:"
echo "  - docs/privacy_policy_en.md"
echo "  - docs/privacy_policy_en.html"
echo "  - docs/index.html"
