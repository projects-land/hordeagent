#!/bin/sh
set -e


echo running dotnet HordeAgent.dll SetServer -Default -Name=Default -Url="$HORDE_SERVER"
dotnet HordeAgent.dll SetServer -Default -Name=Default -Url="$HORDE_SERVER"
dotnet HordeAgent.dll
# exec uv run --extra $DEVICE --no-sync python -m uvicorn api.src.main:app --host 0.0.0.0 --port 8880 --log-level debug