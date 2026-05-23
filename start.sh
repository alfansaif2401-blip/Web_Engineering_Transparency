#!/bin/bash

# DevPulse Hub — Auto Start Script
# Compatible: macOS, Linux

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo ""
echo -e "${CYAN}  ██████╗ ███████╗██╗   ██╗██████╗ ██╗   ██╗██╗     ███████╗███████╗${NC}"
echo -e "${CYAN}  ██╔══██╗██╔════╝██║   ██║██╔══██╗██║   ██║██║     ██╔════╝██╔════╝${NC}"
echo -e "${CYAN}  ██║  ██║█████╗  ██║   ██║██████╔╝██║   ██║██║     ███████╗█████╗  ${NC}"
echo -e "${CYAN}  ██║  ██║██╔══╝  ╚██╗ ██╔╝██╔═══╝ ██║   ██║██║     ╚════██║██╔══╝  ${NC}"
echo -e "${CYAN}  ██████╔╝███████╗ ╚████╔╝ ██║     ╚██████╔╝███████╗███████║███████╗${NC}"
echo -e "${CYAN}  ╚═════╝ ╚══════╝  ╚═══╝  ╚═╝      ╚═════╝ ╚══════╝╚══════╝╚══════╝${NC}"
echo ""
echo -e "${YELLOW}  Engineering Transparency Hub${NC}"
echo ""

# Check Node.js
if ! command -v node &> /dev/null; then
  echo -e "${RED}✗ Node.js not found! Please install Node.js v18+ from https://nodejs.org${NC}"
  exit 1
fi

NODE_VER=$(node --version | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VER" -lt 18 ]; then
  echo -e "${RED}✗ Node.js v18+ required. Found: $(node --version)${NC}"
  exit 1
fi

echo -e "${GREEN}✓ Node.js $(node --version) detected${NC}"

# Install root deps
echo ""
echo -e "${CYAN}[1/3] Installing root dependencies...${NC}"
npm install --silent

# Install backend deps
echo -e "${CYAN}[2/3] Installing backend dependencies...${NC}"
cd backend && npm install --silent
if [ $? -ne 0 ]; then
  echo -e "${RED}✗ Backend install failed. Check errors above.${NC}"
  exit 1
fi
cd ..

# Install frontend deps
echo -e "${CYAN}[3/3] Installing frontend dependencies...${NC}"
cd frontend && npm install --silent
if [ $? -ne 0 ]; then
  echo -e "${RED}✗ Frontend install failed. Check errors above.${NC}"
  exit 1
fi
cd ..

echo ""
echo -e "${GREEN}✓ All dependencies installed!${NC}"
echo ""
echo -e "${CYAN}════════════════════════════════════════${NC}"
echo -e "${GREEN}  🚀 Starting DevPulse Hub...${NC}"
echo -e "${CYAN}════════════════════════════════════════${NC}"
echo ""
echo -e "  ${CYAN}Frontend:${NC} http://localhost:5173"
echo -e "  ${CYAN}Backend:${NC}  http://localhost:5000"
echo ""
echo -e "${YELLOW}  Demo Login:${NC}"
echo -e "  ${YELLOW}Superadmin:${NC} superadmin@devpulse.io / super123"
echo -e "  ${YELLOW}Admin:${NC}      admin@devpulse.io / admin123"
echo ""
echo -e "  Press ${RED}Ctrl+C${NC} to stop all services"
echo ""

npm start
