#!/usr/bin/env python3
"""
Script di avvio per il sistema Percorsi Ottimali Roma
"""

import subprocess
import sys

def check_requirements():
    """Verifica che tutti i requisiti siano installati"""
    print("🔍 Verifico i requisiti...")
    
    # Verifica Python
    if sys.version_info < (3, 6):
        print("❌ Python 3.6+ richiesto")
        return False
    
    # Verifica SWI-Prolog
    try:
        result = subprocess.run(['swipl', '--version'], capture_output=True, text=True)
        if result.returncode == 0:
            print("✅ SWI-Prolog installato")
        else:
            print("❌ SWI-Prolog non trovato")
            return False
    except FileNotFoundError:
        print("❌ SWI-Prolog non installato")
        return False
    
    # Verifica Flask
    try:
        import flask
        print("✅ Flask installato")
    except ImportError:
        print("❌ Flask non installato. Installo...")
        subprocess.run([sys.executable, '-m', 'pip', 'install', 'flask', 'flask-cors'])
        print("✅ Flask installato")
    
    return True


def start_server():
    """Avvia il server API"""
    print("\n🚀 Avvio il server API...")
    print("=" * 50)
    print("🌐 Server: http://127.0.0.1:8000")
    print("🗺️ Interfaccia: Interfaccia/mappaRoma.html")
    print("⏹️  Premi Ctrl+C per fermare")
    print("=" * 50)
    
    try:
        subprocess.run([sys.executable, 'api_server.py'])
    except KeyboardInterrupt:
        print("\n👋 Server fermato")
    except Exception as e:
        print(f"❌ Errore server: {e}")

def main():
    """Funzione principale"""
    print("🏛️ PERCORSI OTTIMALI ROMA - Sistema A*")
    print("=" * 50)
    
    # Verifica requisiti
    if not check_requirements():
        print("\n❌ Requisiti mancanti. Installa e riprova.")
        return
    
    # Avvia server
    start_server()

if __name__ == "__main__":
    main()
