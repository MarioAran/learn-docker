#!/bin/bash
# convert-wordpress-to-k8s.sh

echo "📦 Convirtiendo docker-compose.yml a Kubernetes..."

# 1. Convertir con Kompose
docker run --rm -it \
  -v $(pwd):/src \
  --env-file .env \
  femtopixel/kompose convert \
  --out k8s-manifests/

# 2. Crear PVCs automáticamente
cat > k8s-manifests/pvcs.yaml <<EOF
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: mysql-pvc
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 10Gi
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: wordpress-pvc
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 5Gi
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: redis-pvc
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 1Gi
---
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: grafana-pvc
spec:
  accessModes: ["ReadWriteOnce"]
  resources:
    requests:
      storage: 2Gi
EOF

echo "✅ Conversión completada. Revisa la carpeta k8s-manifests/"
echo "📝 Recuerda editar los archivos para usar los PVCs y Secrets"
