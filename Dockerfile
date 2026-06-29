FROM tillsteinbach/carconnectivity-mqtt:0.10.4

USER root

RUN apt-get update \
    && apt-get install --no-install-recommends -y git ca-certificates \
    && /opt/venv/bin/pip install \
       --no-cache-dir \
       --force-reinstall \
       --no-deps \
       "git+https://github.com/oldgitdaddy/CarConnectivity-connector-volkswagen.git@3c568a26c68ab933e11ca9548e2b6d07ab31319b" \
    && apt-get purge -y --auto-remove git \
    && rm -rf /var/lib/apt/lists/*