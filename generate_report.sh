#! /bin/bash

sudo docker compose up -d
asciidoctor-pdf -r asciidoctor-kroki \
  -a kroki-server-url=http://localhost:8000 \
  -a allow-uri-read \
  risques_tp1.adoc
