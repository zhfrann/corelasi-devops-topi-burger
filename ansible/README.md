# Ansible — CORELASI (UAS DevOps)

Role **Anggota 5 (Ansible)**: provisioning managed host (server VM) sebagai prasyarat cluster Kubernetes.

## Managed host

| Item | Nilai |
|---|---|
| VM | Proxmox VMID 111 `almalinux-lab-gui` |
| Hostname | `serverc.lab` |
| IP | `192.168.1.48` |
| OS | AlmaLinux 9.9 |
| User | `xeron` (wheel, docker) |

## Struktur

```
ansible/
├── inventory.ini     # managed host + koneksi
├── playbook.yml      # provisioning Docker, kubectl, Helm, Minikube
└── README.md
```

## Menjalankan

Dari host target (connection=local):

```bash
cd ~/ansible-alma
ansible-playbook -i inventory.ini playbook.yml -e ansible_become_password=<sudo-pass>
```

## Yang diprovision

1. Prasyarat: ca-certificates, curl, tar, gzip, git, jq, conntrack-tools, socat
2. **Docker** — repo docker-ce-stable (CentOS `$releasever`), `docker-ce`, `docker-ce-cli`, `containerd.io`, `docker-compose-plugin`; service enabled; user masuk group docker
3. **kubectl** v1.37.0 — `/usr/local/bin/kubectl`, checksum SHA256 dari dl.k8s.io
4. **Helm** 3.16.3 — `/usr/local/bin/helm`
5. **Minikube** v1.39.0 — `/usr/local/bin/minikube`
6. **Verifikasi** — versi keempat tool di-print sebagai bukti

## Hasil terverifikasi

```
serverc.lab : ok=12  changed=0  failed=0  skipped=1   (idempotent)
Docker 29.10.1 · kubectl v1.37.0 · Helm v3.16.3 · minikube v1.39.0
kubectl get nodes → minikube Ready control-plane v1.37.0
```

## Cluster (setelah provisioning)

```bash
minikube start --driver=docker --cpus=2 --memory=1500 --force
minikube status
kubectl get nodes
```
