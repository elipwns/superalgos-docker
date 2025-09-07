# Superalgos Docker

A clean, lightweight Docker setup for [Superalgos](https://github.com/Superalgos/Superalgos) trading platform. This repo provides a minimal, production-ready environment without the bloat of the main repository.

## Features

- 🐳 **Docker containerized** - Stable, isolated environment
- 📦 **Git submodules** - Clean plugin management
- 🔒 **Security focused** - Secrets properly isolated
- ⚡ **High performance** - 32GB RAM, 12 CPU cores by default
- 🚀 **One-click setup** - Automated installation scripts

## Quick Start

### Windows
```cmd
git clone --recursive https://github.com/elipwns/superalgos-docker.git
cd superalgos-docker
setup.bat
```

### Linux/Mac
```bash
git clone --recursive https://github.com/elipwns/superalgos-docker.git
cd superalgos-docker
./setup.sh
```

### Manual Setup
```bash
# Clone with submodules
git clone --recursive https://github.com/elipwns/superalgos-docker.git
cd superalgos-docker

# Create directories
mkdir -p data workspaces secrets logs

# Start container
docker-compose up -d
```

## Access
- **Web Interface**: http://localhost:34248
- **Container logs**: `docker-compose logs -f`

## Configuration

1. **Add your API keys** to `secrets/` folder
2. **Configure exchanges** in the web interface
3. **Set up user profile** in Governance section

## File Structure
```
superalgos-docker/
├── docker-compose.yml    # Container configuration
├── data/                 # Market data (auto-generated)
├── workspaces/          # Your trading workspaces
├── secrets/             # API keys (gitignored)
├── logs/                # Application logs
└── Plugins/             # Git submodules
    ├── Algorithmic-Trading/  # 6 trading strategies
    ├── Data-Mining/         # Exchange connections
    ├── Portfolio-Management/ # Advanced portfolio features
    └── ...
```

## Available Strategies

- **Lightning Strike** - Scalping strategy
- **BB-Top-Bounce** - Bollinger Bands mean reversion
- **Sparta-WHB** - Weak hands buster volatility
- **WEMA System** - Trend following
- **Keltner_Bollinger** - Dual indicator system
- **Cointegration Strategy** - Statistical arbitrage

## Management Commands

```bash
# Start
docker-compose up -d

# Stop
docker-compose down

# Restart
docker-compose restart

# View logs
docker-compose logs -f superalgos

# Update plugins
git submodule update --remote

# Update container
docker-compose pull && docker-compose up -d
```

## Resource Configuration

Default limits (adjust in `docker-compose.yml`):
- **Memory**: 32GB
- **CPU**: 12 cores

## Security

- API keys stored in `secrets/` (gitignored)
- No sensitive data in version control
- Isolated container environment
- Minimal attack surface

## Why This Repo?

- **Lightweight**: No bloated main repo (2GB+ vs <10MB)
- **Stable**: Docker isolation prevents system lockups
- **Clean**: Only essential files, proper gitignore
- **Maintainable**: Git submodules for easy updates
- **Secure**: Proper secrets management

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project follows the same license as [Superalgos](https://github.com/Superalgos/Superalgos).

## Support

- [Superalgos Documentation](https://docs.superalgos.org/)
- [Superalgos Community](https://t.me/superalgoscommunity)
- [Issues](https://github.com/elipwns/superalgos-docker/issues)