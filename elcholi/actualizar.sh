#!/bin/bash

set -e

# ==========================================
# CONFIGURACIÓN
# ==========================================

ORIGEN="/POS/base/POS/restaurant/"

DESTINOS=(
    "/opt/elcholi/"
)

# Archivo que NO queremos copiar/reemplazar
EXCLUIR="docker-compose.yml"


# ==========================================
# ACTUALIZAR INSTANCIAS
# ==========================================

echo "=========================================="
echo "   ACTUALIZACIÓN DE INSTANCIAS"
echo "=========================================="

for DESTINO in "${DESTINOS[@]}"; do

    echo ""
    echo "------------------------------------------"
    echo "Actualizando: $DESTINO"
    echo "------------------------------------------"

    # Verificar que exista el destino
    if [ ! -d "$DESTINO" ]; then
        echo "ERROR: No existe $DESTINO"
        continue
    fi

    # Copiar contenido excluyendo docker-compose.yml
    rsync -av \
        --exclude="docker-compose.yml" \
	--exclude="media/" \
        "$ORIGEN/" \
        "$DESTINO/"

    echo "Código actualizado."

    # Levantar Docker Compose de ESTA instancia
    cd "$DESTINO"

    echo "Reconstruyendo contenedores..."

    docker compose up -d --build

    echo "Instancia actualizada correctamente."

done


echo ""
echo "=========================================="
echo " TODAS LAS INSTANCIAS FUERON ACTUALIZADAS"
echo "=========================================="
