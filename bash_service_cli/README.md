# Bash Service CLI

A Bash wrapper for running a Python service management CLI.

## Features

- List services
- Check service status
- Start services
- Stop services
- Run pytest tests
- Handle invalid commands
- Run correctly from different directories

## Files

- `run.sh` — Bash entry point
- `service_cli.py` — Python CLI application
- `services.json` — service state storage
- `test_service_cli.py` — pytest tests
- `app.log` — application logs

## Usage

```bash
./run.sh list
./run.sh status nginx
./run.sh start nginx
./run.sh stop nginx
./run.sh test
