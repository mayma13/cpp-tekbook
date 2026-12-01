FROM gcc:13 AS build

RUN apt-get update -qq \
    && apt-get install -y -qq --no-install-recommends cmake git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_EXE_LINKER_FLAGS="-static-libstdc++ -static-libgcc" \
    && cmake --build build --parallel

FROM python:3.12-slim-bookworm
WORKDIR /app
COPY --from=build /app/build/tekbook_app /app/tekbook_app
USER 65532:65532
COPY serve.sh /app/serve.sh
EXPOSE 8080
ENTRYPOINT ["/bin/sh", "/app/serve.sh"]
