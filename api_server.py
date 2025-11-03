from flask import Flask, request, jsonify
from flask_cors import CORS
import subprocess

app = Flask(__name__)
CORS(app)

# Percorso alla knowledge base Prolog
KB_PATH = "kb_clean.pl"

def query_prolog(query):
    """Esegue una query Prolog e restituisce i risultati"""
    try:
        # Comando per eseguire la query con output
        cmd = f'swipl -g "{query}, write(\'SUCCESS\'), halt." -t "halt." {KB_PATH}'
        result = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=30)
        
        if result.returncode == 0:
            output = result.stdout.strip()
            if 'SUCCESS' in output:
                return output
            else:
                return None
        else:
            print(f"Errore Prolog: {result.stderr}")
            return None
    except subprocess.TimeoutExpired:
        print("Timeout nella query Prolog")
        return None
    except Exception as e:
        print(f"Errore nell'esecuzione query: {e}")
        return None

@app.route('/log_selection', methods=['POST'])
def log_selection():
    """Log della selezione di partenza e arrivo"""
    try:
        data = request.get_json()
        partenza = data.get('partenza')
        arrivo = data.get('arrivo')
        citta = data.get('citta')
        
        print(f"Selezione: {citta} - Partenza: {partenza}, Arrivo: {arrivo}")
        
        return jsonify({"status": "success"})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route('/calcola_percorso', methods=['POST'])
def calcola_percorso():
    """Calcola il percorso ottimale usando ricerca_percorso_ottimale"""
    try:
        data = request.get_json()
        partenza = data.get('partenza')
        arrivo = data.get('arrivo')
        citta = data.get('citta')
        
        # Per Barcellona, usa direttamente gli ID numerici come per Roma
        citta_lower = citta.lower()
        
        if citta_lower == "barcellona":
            # Per Barcellona, converto gli ID in nomi POI prima di chiamare ricerca_percorso_ottimale
            # Trova nome POI partenza
            partenza_query = f"showplace({citta_lower}, NomePartenza, _, _, _, _, {partenza}), write('NomePartenza='), write(NomePartenza)"
            partenza_result = query_prolog(partenza_query)
            if not partenza_result or 'NomePartenza=' not in partenza_result:
                return jsonify({"percorso": [], "costo": 0.0})
            nome_partenza = partenza_result.split('NomePartenza=')[1].replace('SUCCESS', '').strip()
            
            # Trova nome POI arrivo
            arrivo_query = f"showplace({citta_lower}, NomeArrivo, _, _, _, _, {arrivo}), write('NomeArrivo='), write(NomeArrivo)"
            arrivo_result = query_prolog(arrivo_query)
            if not arrivo_result or 'NomeArrivo=' not in arrivo_result:
                return jsonify({"percorso": [], "costo": 0.0})
            nome_arrivo = arrivo_result.split('NomeArrivo=')[1].replace('SUCCESS', '').strip()
            
            # Query per calcolare il percorso usando ricerca_percorso_ottimale con nomi
            # Ottieni anche la percentuale finale utilizzata dal vincolo adattivo
            query = f"ricerca_percorso_ottimale({citta_lower}, {nome_partenza}, {nome_arrivo}, Percorso, Costo), poi_in_area_ricerca_adattiva_semplice({citta_lower}, {nome_partenza}, {nome_arrivo}, PercentualeFinale, _), write('Percorso='), write(Percorso), write(', Costo='), write(Costo), write(', Percentuale='), write(PercentualeFinale)"
        else:
            # Per Roma, converto gli ID in nomi POI
            # Trova nome POI partenza
            partenza_query = f"showplace({citta_lower}, NomePartenza, _, _, _, _, {partenza}), write('NomePartenza='), write(NomePartenza)"
            partenza_result = query_prolog(partenza_query)
            if not partenza_result or 'NomePartenza=' not in partenza_result:
                print(f"[ERROR] Impossibile trovare nome POI partenza (ID: {partenza})")
                return jsonify({"percorso": [], "costo": 0.0})
            nome_partenza = partenza_result.split('NomePartenza=')[1].replace('SUCCESS', '').strip()
            
            # Trova nome POI arrivo
            arrivo_query = f"showplace({citta_lower}, NomeArrivo, _, _, _, _, {arrivo}), write('NomeArrivo='), write(NomeArrivo)"
            arrivo_result = query_prolog(arrivo_query)
            if not arrivo_result or 'NomeArrivo=' not in arrivo_result:
                print(f"[ERROR] Impossibile trovare nome POI arrivo (ID: {arrivo})")
                return jsonify({"percorso": [], "costo": 0.0})
            nome_arrivo = arrivo_result.split('NomeArrivo=')[1].replace('SUCCESS', '').strip()
            
            # Query per calcolare il percorso usando ricerca_percorso_ottimale con nomi
            # Ottieni anche la percentuale finale utilizzata dal vincolo adattivo
            query = f"ricerca_percorso_ottimale({citta_lower}, {nome_partenza}, {nome_arrivo}, Percorso, Costo), poi_in_area_ricerca_adattiva_semplice({citta_lower}, {nome_partenza}, {nome_arrivo}, PercentualeFinale, _), write('Percorso='), write(Percorso), write(', Costo='), write(Costo), write(', Percentuale='), write(PercentualeFinale)"
        result = query_prolog(query)
        
        if result and result != "false":
            # Parsing del risultato
            clean_result = result.replace('SUCCESS', '').strip()
            percorso = []
            costo = 0.0
            
            # Estrai percorso
            if 'Percorso=' in clean_result:
                percorso_part = clean_result.split('Percorso=')[1].split(', Costo=')[0]
                percorso_str = percorso_part.replace('[', '').replace(']', '').replace(' ', '')
                if percorso_str:
                    if citta_lower == "barcellona":
                        # Per Barcellona, converte nomi POI in ID numerici
                        percorso = []
                        for nome in percorso_str.split(','):
                            if nome.strip():
                                # Trova l'ID del POI usando la città corretta
                                id_query = f"showplace({citta_lower}, {nome.strip()}, _, _, _, _, ID), write('ID='), write(ID)"
                                id_result = query_prolog(id_query)
                                if id_result and 'ID=' in id_result:
                                    try:
                                        poi_id = int(id_result.split('ID=')[1].replace('SUCCESS', '').strip())
                                        percorso.append(poi_id)
                                    except:
                                        pass
                    else:
                        # Per Roma, converte nomi in ID numerici
                        percorso = []
                        for nome in percorso_str.split(','):
                            if nome.strip():
                                # Trova l'ID del POI usando la città corretta
                                id_query = f"showplace({citta_lower}, {nome.strip()}, _, _, _, _, ID), write('ID='), write(ID)"
                                id_result = query_prolog(id_query)
                                if id_result and 'ID=' in id_result:
                                    try:
                                        poi_id = int(id_result.split('ID=')[1].replace('SUCCESS', '').strip())
                                        percorso.append(poi_id)
                                    except:
                                        pass
            
            # Estrai costo
            if 'Costo=' in clean_result:
                costo_str = clean_result.split('Costo=')[1].split(', Percentuale=')[0].strip()
                try:
                    costo = float(costo_str)
                except:
                    costo = 0.0
            
            # Estrai percentuale finale utilizzata
            percentuale = 100.0  # Default
            if 'Percentuale=' in clean_result:
                percentuale_str = clean_result.split('Percentuale=')[1].strip()
                try:
                    percentuale = float(percentuale_str)
                except:
                    percentuale = 100.0
            
            return jsonify({
                "percorso": percorso,
                "costo": costo,
                "percentuale": percentuale
            })
        else:
            return jsonify({
                "percorso": [],
                "costo": 0.0,
                "percentuale": 100.0
            })
            
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route('/poi_details', methods=['POST'])
def poi_details():
    """Recupera i dettagli dei POI dalla knowledge base"""
    try:
        data = request.get_json()
        citta = data.get('citta', 'roma')
        poi_names = data.get('poi_names', [])
        mese = data.get('mese', 'gen')
        giorno = data.get('giorno', 'lun')
        
        dettagli = []
        
        for poi_name in poi_names:
            # Query per ottenere i dettagli del POI
            query = f"showplace({citta}, {poi_name}, Lat, Lon, Valutazione, TipoCosto, ID), write('Lat='), write(Lat), write(', Lon='), write(Lon), write(', Valutazione='), write(Valutazione), write(', TipoCosto='), write(TipoCosto), write(', ID='), write(ID)"
            
            result = query_prolog(query)
            
            if result and result != "false":
                # Parsing del risultato base - formato: Lat=41.8986159, Lon=12.4768334, Valutazione=4.8, TipoCosto=pagamento, ID=1
                poi_data = {
                    "nome": poi_name,
                    "id": 0,
                    "categoria": "monumento",
                    "tipo_costo": "gratuito",
                    "costo": 0.0,
                    "valutazione": 4.0,
                    "orario": "Orari non disponibili"
                }
                
                # Estrai dati dal formato Lat=..., Lon=..., Valutazione=..., TipoCosto=..., ID=...
                # Rimuovi SUCCESS dalla fine
                clean_result = result.replace('SUCCESS', '').strip()
                parts = clean_result.split(', ')
                for part in parts:
                    if 'ID=' in part:
                        try:
                            poi_data["id"] = int(part.split('ID=')[1].strip())
                        except:
                            pass
                    elif 'TipoCosto=' in part:
                        tipo = part.split('TipoCosto=')[1].strip()
                        poi_data["tipo_costo"] = tipo
                    elif 'Valutazione=' in part:
                        try:
                            poi_data["valutazione"] = float(part.split('Valutazione=')[1].strip())
                        except:
                            pass
                
                # Query per categoria
                cat_query = f"category({citta}, {poi_name}, Categoria), write('Categoria='), write(Categoria)"
                cat_result = query_prolog(cat_query)
                if cat_result and 'Categoria=' in cat_result:
                    clean_cat = cat_result.replace('SUCCESS', '').strip()
                    poi_data["categoria"] = clean_cat.split('Categoria=')[1].strip()
                
                # Query per costo
                cost_query = f"costo_ingresso({citta}, {poi_name}, Costo), write('Costo='), write(Costo)"
                cost_result = query_prolog(cost_query)
                if cost_result and 'Costo=' in cost_result:
                    try:
                        clean_cost = cost_result.replace('SUCCESS', '').strip()
                        poi_data["costo"] = float(clean_cost.split('Costo=')[1].strip())
                    except:
                        pass
                
                # Query per orario
                orario_query = f"orario_stagione({citta}, {poi_name}, {mese}, {giorno}, Orario), write('Orario='), write(Orario)"
                orario_result = query_prolog(orario_query)
                if orario_result and 'Orario=' in orario_result:
                    clean_orario = orario_result.replace('SUCCESS', '').strip()
                    orario = clean_orario.split('Orario=')[1].strip()
                    poi_data["orario"] = orario.replace('"', '')
                
                dettagli.append(poi_data)
        
        return jsonify({"dettagli": dettagli})
        
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route('/query_info', methods=['POST'])
def query_info():
    """Esegue query informative sulla knowledge base"""
    try:
        data = request.get_json()
        citta = data.get('citta', 'roma')
        query_type = data.get('queryType')
        
        if query_type == 'always_accessible':
            query = f"findall(Nome, showplace({citta}, Nome, _, _, _, gratuito, _), Lista)"
        elif query_type == 'by_category':
            categoria = data.get('category', 'monumento')
            query = f"findall(Nome, category({citta}, Nome, {categoria}), Lista)"
        elif query_type == 'free':
            query = f"findall(Nome, showplace({citta}, Nome, _, _, _, gratuito, _), Lista)"
        elif query_type == 'open_on':
            giorno = data.get('day', 'lun')
            query = f"findall(Nome, orario_stagione({citta}, Nome, _, {giorno}, _), Lista)"
        elif query_type == 'paid':
            query = f"findall(Nome, showplace({citta}, Nome, _, _, _, pagamento, _), Lista)"
        elif query_type == 'info_place':
            place_id = data.get('place_id')
            query = f"showplace({citta}, Nome, Lat, Lon, Valutazione, TipoCosto, {place_id})"
        elif query_type == 'valutazioni':
            place_id = data.get('place_id')
            query = f"showplace({citta}, Nome, _, _, Valutazione, _, {place_id})"
        else:
            return jsonify({"risultato": "Tipo di query non supportato"})
        
        result = query_prolog(query)
        
        if result and result != "false":
            if query_type in ['info_place', 'valutazioni']:
                # Per query specifiche, restituisci il risultato diretto
                return jsonify({"risultato": result})
            else:
                # Per query con liste, estrai la lista
                if 'Lista =' in result:
                    lista_str = result.split('Lista =')[1].strip()
                    # Parsing della lista Prolog
                    lista_str = lista_str.replace('[', '').replace(']', '').replace(' ', '')
                    if lista_str:
                        lista = [x.strip() for x in lista_str.split(',')]
                        return jsonify({"risultato": lista})
                    else:
                        return jsonify({"risultato": []})
                else:
                    return jsonify({"risultato": result})
        else:
            return jsonify({"risultato": "Nessun risultato trovato"})
            
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    print("🚀 Avvio API Server per Percorsi Ottimali Roma")
    print("📊 Knowledge Base: kb_clean.pl")
    print("🌐 Server disponibile su: http://127.0.0.1:8000")
    print("🗺️ Interfaccia: Interfaccia/mappaRoma.html")
    print("=" * 50)
    app.run(host='127.0.0.1', port=8000)
