FROM tillsteinbach/carconnectivity-mqtt:0.10.4

USER root

RUN apt-get update \
    && apt-get install --no-install-recommends -y git ca-certificates \
    && /opt/venv/bin/pip install \
       --no-cache-dir \
       --force-reinstall \
       --no-deps \
       "git+https://github.com/oldgitdaddy/CarConnectivity-connector-volkswagen.git@3c568a26c68ab933e11ca9548e2b6d07ab31319b" \
    && CONNECTOR_FILE="$(/opt/venv/bin/python -c 'import carconnectivity_connectors.volkswagen.auth.vw_web_session as m; print(m.__file__)')" \
    && sed -i "s|'user-agent': None|'user-agent': 'Volkswagen/3.61.0-android/14'|g" "$CONNECTOR_FILE" \
    && sed -i "s|'x-android-package-name': None|'x-android-package-name': 'com.volkswagen.weconnect'|g" "$CONNECTOR_FILE" \
    && grep -nE "'user-agent'|'x-android-package-name'" "$CONNECTOR_FILE" \
    && apt-get purge -y --auto-remove git \
    && rm -rf /var/lib/apt/lists/*