{ pkgs, ... }:

{
    services.ollama = {
        enable = false;
        package = pkgs.ollama-cpu;

        loadModels = [
            "qwen3:4b"
        ];
        syncModels = true;

        # Sensible defaults for a 32GB RAM system
        environmentVariables = {
            OLLAMA_CONTEXT_LENGTH = "8192";
            OLLAMA_KEEP_ALIVE = "10m";
        };
    };

    services.open-webui = {
        enable = false;
        port = 4040;
        environment = {
            OLLAMA_BASE_URL = "http://127.0.0.1:11434";
            WEBUI_AUTH = "False";
        };
    };
}
