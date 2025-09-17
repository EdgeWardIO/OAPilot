# OAPilot - Offline AI Pilot System

🤖 **Fully offline AI assistant** with local LLM and MCP server integration, optimized for resource-constrained environments (8GB RAM).

## ⚡ Quick Install (Ubuntu/WSL2)

### One-Line Installation
```bash
curl -fsSL https://raw.githubusercontent.com/EdgeWardIO/OAPilot/main/oapilot-installer.sh | bash
```

### Alternative: Manual Clone
```bash
git clone https://github.com/EdgeWardIO/OAPilot.git oapilot
cd oapilot
./install.sh
./quick-start.sh
```

## 🎯 Features

- ✅ **100% Offline** - No cloud dependencies after setup
- ✅ **Resource Optimized** - Runs on 8GB RAM with <100GB storage  
- ✅ **Local LLM** - Uses Ollama with quantized models (Phi-3, Gemma, Qwen)
- ✅ **MCP Integration** - Auto-discovers and connects to MCP servers
- ✅ **Persistent Chat** - SQLite-backed conversation history
- ✅ **Artifact Management** - Saves generated code, documents, diagrams
- ✅ **Web Interface** - React-based UI accessible from Windows browser
- ✅ **Air-Gapped Ready** - Perfect for secure environments

## 🖥️ System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| **RAM** | 8GB (4GB+ available) | 16GB |
| **Storage** | 15GB free | 50GB+ SSD |
| **OS** | Ubuntu 18.04+ / WSL2 | Ubuntu 22.04+ |
| **CPU** | 4 cores | 8+ cores |

## 🚀 Usage

After installation:

```bash
# Quick start (downloads model and starts)
./quick-start.sh

# Manual start
ollama pull phi3:mini    # Download AI model
./scripts/start.sh       # Start services

# Access web interface
# Open: http://localhost:8080

# Stop services
./scripts/stop.sh

# Monitor system resources
./scripts/monitor.sh
```

## 🔧 Configuration

Edit `backend/.env` to customize:

```env
# LLM Model (choose based on available RAM)
LLM_MODEL=phi3:mini          # 2GB RAM - Best balance
LLM_MODEL=gemma:2b           # 1.5GB RAM - Fastest
LLM_MODEL=qwen2:1.5b         # 1GB RAM - Minimal memory
LLM_MODEL=mistral:7b-q4      # 3.8GB RAM - Best quality

# Resource Limits
MAX_MEMORY_MB=512
MAX_DB_SIZE_MB=1024
MAX_ARTIFACTS_SIZE_GB=5

# Web Interface
HOST=0.0.0.0
PORT=8080
```

## 🛠️ MCP Server Setup

OAPilot auto-discovers MCP servers running in Docker:

```bash
cd docker
# Edit docker-compose.yml with your MCP servers
docker-compose up -d
```

## 📊 Resource Usage

| State | RAM Usage | Storage | Description |
|-------|-----------|---------|-------------|
| Idle | ~1.5GB | ~500MB | Backend only |
| Active | ~4-5GB | ~10-15GB | With model loaded |
| Peak | ~6GB | ~20GB | During inference |

## 🔍 Troubleshooting

### Common Issues

**Out of Memory**
```bash
# Use smaller model
ollama pull qwen2:1.5b
# Edit backend/.env: LLM_MODEL=qwen2:1.5b
./scripts/start.sh
```

**Port Already in Use**
```bash
# Check what's using port 8080
sudo lsof -i :8080
# Or change port in backend/.env: PORT=8081
```

**Backend Won't Start**
```bash
# Check logs
tail -f logs/backend.log

# Restart services
./scripts/stop.sh
./scripts/start.sh
```

**Slow Performance**
```bash
# Monitor resources
curl http://localhost:8080/api/v1/resources

# Switch to faster model
ollama pull gemma:2b
# Edit backend/.env: LLM_MODEL=gemma:2b
```

### Performance Optimization

```bash
# Clean up storage
curl -X POST http://localhost:8080/api/v1/storage/cleanup

# Check system health
curl http://localhost:8080/api/v1/health

# Monitor system
./scripts/monitor.sh
```

## 📚 Documentation

- [Setup Guide](docs/SETUP.md) - Detailed installation instructions
- [API Reference](http://localhost:8080/docs) - OpenAPI documentation (when running)
- Web Interface: http://localhost:8080

## 🔄 Updates

```bash
# Update to latest version
cd oapilot
git pull origin main
./install.sh  # Reinstall dependencies if needed
./scripts/start.sh
```

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)  
5. Open Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🔒 Security

OAPilot is designed for air-gapped environments:
- All data stays local
- No telemetry or external calls
- Secure by default configuration
- Perfect for regulated industries

## ⭐ Star This Repository

If OAPilot is useful for you, please star this repository to help others discover it!

---

**Made with ❤️ for secure, offline AI assistance**

### Quick Commands Reference

```bash
# Install
curl -fsSL https://raw.githubusercontent.com/EdgeWardIO/OAPilot/main/oapilot-installer.sh | bash

# Start
cd oapilot && ./quick-start.sh

# Access
http://localhost:8080

# Stop
./scripts/stop.sh
```