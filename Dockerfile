FROM mcr.microsoft.com/dotnet/runtime:8.0

RUN  apt update && apt install -y --no-install-recommends \
    curl \
    unzip \
    nano \
    wine \
    wine64 \
    libwine \
    fonts-wine

# Copy wine wrapper    
COPY wine-wrap /usr/bin/wine-wrap
RUN chmod +x /usr/bin/wine-wrap

# Setup folder for wine data
#RUN mkdir -p /opt/horde/wine-data

# Create user
RUN useradd -m -u 1001 -U appuser
USER appuser 

# Download & 
WORKDIR /Horde
ARG HORDE_SERVER=http://horde.projects.land:13340
ENV HORDE_SERVER=${HORDE_SERVER}
RUN curl ${HORDE_SERVER}/api/v1/agentsoftware/default/zip --output ./HordeAgent.zip
RUN unzip HordeAgent.zip -d . && mkdir Data && mkdir -p .local/share && mkdir wine-data
COPY --chown=appuser:appuser appsettings.Build.json ./appsettings.Build.json
COPY --chown=appuser:appuser entrypoint.sh ./entrypoint.sh
RUN chmod +x ./entrypoint.sh
ENV XDG_DATA_HOME=/Horde/.local/share


ENV WINEDEBUG=-all
ENV WINEARCH=win64
ENV WINEPREFIX=/Horde/wine-data

# Overwrite UE_HORDE_SHARED_DIR to point to C:\ which will exist inside Wine.
# This in turn is mounted under WINEPREFIX specified above
ENV UE_HORDE_SHARED_DIR="C:\\Uba"
	 
# if [ -n "$${UE_HORDE_TERMINATION_SIGNAL_FILE}" ]; then
#   # Rewrite Linux path to be a Windows path under Z:\ which maps to / in Wine (replacing slashes with backslashes)
#   export UE_HORDE_TERMINATION_SIGNAL_FILE="Z:$${UE_HORDE_TERMINATION_SIGNAL_FILE//\//\\}"
# fi
    
EXPOSE 7000
CMD ["./entrypoint.sh" ]