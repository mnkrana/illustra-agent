FROM oven/bun:1.3.11
WORKDIR /app
COPY package.json bun.lockb ./
RUN bun install --frozen-lockfile
COPY src ./src
COPY tsconfig.json .
EXPOSE 8080
CMD ["bun", "src/index.ts"]