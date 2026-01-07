# DHIS2 Apache Doris Setup

Docker Compose configuration for running Apache Doris as an OLAP database for DHIS2.

## Components

- **Frontend (FE)**: Query coordinator and metadata manager (custom image with JDK 17)
- **Backend (BE)**: Data storage and computation node

## Quick Start

```bash
docker compose up -d
```

## Ports

| Service | Port | Description |
|---------|------|-------------|
| FE | 8030 | HTTP API |
| FE | 9030 | MySQL protocol (query port) |
| FE | 9010 | Edit log port |
| BE | 8040 | HTTP API |
| BE | 9050 | Heartbeat port |

## Connecting

Connect via MySQL client:

```bash
mysql -h 127.0.0.1 -P 9030 -u root
```

## Configuration

- `config/fe.conf` - Frontend configuration
- `config/create-doris-database.sql` - Database initialization script
- `config/postgresql-42.7.8.jar` - PostgreSQL JDBC driver for catalog connections

## Data Persistence

Named volumes store persistent data:
- `doris-fe-meta` - Frontend metadata
- `doris-fe-log` - Frontend logs
- `doris-be-storage` - Backend data storage
- `doris-be-log` - Backend logs

## Requirements

- Docker with Compose v2
- 16GB+ RAM recommended (BE has 16GB memory limit)
