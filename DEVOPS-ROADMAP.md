# DevOps Roadmap

Stage order follows https://roadmap.sh/devops (official resources there). Descriptions own words.

## Mundarija

- [1. Operating Systems](stages/01-operating-systems/README.md)
- [2. Terminal Knowledge](stages/02-terminal/README.md)
- [3. Version Control](stages/03-version-control/README.md)
- [4. Networking & Protocols](stages/04-networking-protocols/README.md)
- [5. Web Servers & Proxies](stages/05-web-servers/README.md)
- [6. Containers](stages/06-containers/README.md)
- [7. Cloud Providers](stages/07-cloud-providers/README.md)
- [8. Serverless](stages/08-serverless/README.md)
- [9. Infrastructure as Code](stages/09-infrastructure-as-code/README.md)
- [10. Configuration Management](stages/10-configuration-management/README.md)
- [11. CI/CD](stages/11-ci-cd/README.md)
- [12. Secret Management](stages/12-secret-management/README.md)
- [13. Infrastructure Monitoring](stages/13-infrastructure-monitoring/README.md)
- [14. Logs Management](stages/14-logs-management/README.md)
- [15. Container Orchestration](stages/15-container-orchestration/README.md)
- [16. GitOps](stages/16-gitops/README.md)
- [17. Service Mesh](stages/17-service-mesh/README.md)
- [18. Cloud Design Patterns](stages/18-cloud-design-patterns/README.md)
- [19. Application Monitoring & Observability](stages/19-observability/README.md)
- [20. Artifact Management](stages/20-artifact-management/README.md)
- [21. Security (DevSecOps)](stages/21-security/README.md)
- [22. Linux Internals & Performance](stages/22-linux-internals/README.md)
- [23. Advanced Networking](stages/23-advanced-networking/README.md)
- [24. Kubernetes Deep Dive](stages/24-kubernetes-deep-dive/README.md)
- [25. SRE Practices](stages/25-sre-practices/README.md)
- [26. Reliability & Resilience](stages/26-reliability-resilience/README.md)
- [27. Databases for Ops](stages/27-databases-for-ops/README.md)
- [28. Advanced Security](stages/28-advanced-security/README.md)
- [29. Platform Engineering](stages/29-platform-engineering/README.md)
- [30. FinOps & Cost](stages/30-finops/README.md)
- [31. Architecture & System Design](stages/31-system-design/README.md)
- [32. Soft Skills & Leadership](stages/32-soft-skills/README.md)

---

## 1. Operating Systems

Papka: [stages/01-operating-systems/](stages/01-operating-systems/README.md)

### Topics

- [ ] Linux: Ubuntu/Debian
- [ ] Alpine
- [ ] FreeBSD (optional)
- [ ] Windows Server basics

### Lab

Ubuntu VM + Alpine container: compare package managers (apt vs apk), init systems (systemd vs OpenRC), image size.

---

## 2. Terminal Knowledge

Papka: [stages/02-terminal/](stages/02-terminal/README.md)

### Topics

- [ ] Shell: bash, zsh
- [ ] Text tools: grep, awk, sed, sort, uniq, cut, jq
- [ ] Process mgmt: ps, top, htop, kill, nice, systemd
- [ ] Performance: vmstat, iostat, sar, free, df, du
- [ ] Networking: ping, dig, curl, ss, netstat, traceroute, tcpdump, nmap
- [ ] Editors: Vim, Nano
- [ ] Permissions, users, groups
- [ ] Cron, systemd timers

### Lab

Write a bash health-check script: disk, memory, load, failed systemd units.

---

## 3. Version Control

Papka: [stages/03-version-control/](stages/03-version-control/README.md)

### Topics

- [ ] Git basics: commit, branch, merge, rebase
- [ ] Remote hosting: GitHub, GitLab, Bitbucket
- [ ] Branching strategies: trunk-based, GitFlow
- [ ] Pull/merge request workflow

### Lab

Resolve a merge conflict and an interactive rebase on a practice repo.

---

## 4. Networking & Protocols

Papka: [stages/04-networking-protocols/](stages/04-networking-protocols/README.md)

### Topics

- [ ] OSI model, TCP/IP
- [ ] DNS, HTTP/HTTPS, TLS/SSL
- [ ] SSH
- [ ] FTP/SFTP
- [ ] SMTP, IMAP, POP3
- [ ] DHCP, NAT, subnets, CIDR
- [ ] Load balancing concepts

### Lab

Trace an HTTPS request end to end: DNS lookup, TCP handshake, TLS, HTTP.

---

## 5. Web Servers & Proxies

Papka: [stages/05-web-servers/](stages/05-web-servers/README.md)

### Topics

- [ ] Nginx
- [ ] Apache
- [ ] Caddy
- [ ] Tomcat
- [ ] IIS (optional)
- [ ] Forward proxy, reverse proxy
- [ ] Caching server, load balancer
- [ ] Firewall basics

### Lab

Nginx reverse proxy in front of 2 app containers with round-robin + TLS.

---

## 6. Containers

Papka: [stages/06-containers/](stages/06-containers/README.md)

### Topics

- [ ] Docker: images, volumes, networks
- [ ] Dockerfile best practices, multi-stage builds
- [ ] Docker Compose
- [ ] Podman, LXC (optional)
- [ ] Container registries

### Lab

Containerize a small app, multi-stage image under 50MB, compose with DB.

---

## 7. Cloud Providers

Papka: [stages/07-cloud-providers/](stages/07-cloud-providers/README.md)

### Topics

- [ ] AWS
- [ ] Azure
- [ ] Google Cloud
- [ ] DigitalOcean / Hetzner / Linode
- [ ] Core services: compute, storage, network, IAM

### Lab

Deploy a VM + object bucket + VPC in one provider (free tier).

---

## 8. Serverless

Papka: [stages/08-serverless/](stages/08-serverless/README.md)

### Topics

- [ ] AWS Lambda
- [ ] Azure Functions
- [ ] GCP Cloud Functions
- [ ] Cloudflare Workers
- [ ] Vercel / Netlify

### Lab

HTTP function that writes to a managed DB.

---

## 9. Infrastructure as Code

Papka: [stages/09-infrastructure-as-code/](stages/09-infrastructure-as-code/README.md)

### Topics

- [ ] Terraform / OpenTofu
- [ ] Pulumi
- [ ] CloudFormation, Bicep
- [ ] State mgmt, modules, workspaces

### Lab

Terraform module provisioning network + VM; remote state backend.

---

## 10. Configuration Management

Papka: [stages/10-configuration-management/](stages/10-configuration-management/README.md)

### Topics

- [ ] Ansible
- [ ] Chef
- [ ] Puppet
- [ ] SaltStack

### Lab

Ansible playbook: harden SSH, install nginx, deploy config via template.

---

## 11. CI/CD

Papka: [stages/11-ci-cd/](stages/11-ci-cd/README.md)

### Topics

- [ ] GitHub Actions
- [ ] GitLab CI
- [ ] Jenkins
- [ ] CircleCI
- [ ] Drone, TeamCity (optional)
- [ ] Deployment strategies: blue-green, canary, rolling

### Lab

Pipeline: lint, test, build image, push registry, deploy to staging.

---

## 12. Secret Management

Papka: [stages/12-secret-management/](stages/12-secret-management/README.md)

### Topics

- [ ] HashiCorp Vault
- [ ] SOPS
- [ ] Sealed Secrets
- [ ] Cloud-specific: AWS Secrets Manager, Azure Key Vault, GCP Secret Manager

### Lab

Store DB password in Vault, inject into app at runtime.

---

## 13. Infrastructure Monitoring

Papka: [stages/13-infrastructure-monitoring/](stages/13-infrastructure-monitoring/README.md)

### Topics

- [ ] Prometheus
- [ ] Grafana
- [ ] Zabbix
- [ ] Datadog
- [ ] Alerting, SLI/SLO

### Lab

Prometheus + node_exporter + Grafana dashboard + one alert rule.

---

## 14. Logs Management

Papka: [stages/14-logs-management/](stages/14-logs-management/README.md)

### Topics

- [ ] ELK / Elastic Stack
- [ ] Loki
- [ ] Graylog
- [ ] Splunk
- [ ] Papertrail

### Lab

Ship nginx logs to Loki, query errors in Grafana.

---

## 15. Container Orchestration

Papka: [stages/15-container-orchestration/](stages/15-container-orchestration/README.md)

### Topics

- [ ] Kubernetes: pods, deployments, services, ingress
- [ ] Helm
- [ ] Kustomize
- [ ] Docker Swarm, Nomad (optional)
- [ ] Managed: EKS, AKS, GKE

### Lab

kind/k3d cluster, deploy app with Helm, ingress, HPA.

---

## 16. GitOps

Papka: [stages/16-gitops/](stages/16-gitops/README.md)

### Topics

- [ ] ArgoCD
- [ ] FluxCD

### Lab

ArgoCD syncing the lab 16 Helm chart from this repo.

---

## 17. Service Mesh

Papka: [stages/17-service-mesh/](stages/17-service-mesh/README.md)

### Topics

- [ ] Istio
- [ ] Linkerd
- [ ] Consul

### Lab

Linkerd on kind cluster, view mTLS + golden metrics.

---

## 18. Cloud Design Patterns

Papka: [stages/18-cloud-design-patterns/](stages/18-cloud-design-patterns/README.md)

### Topics

- [ ] Availability
- [ ] Data management
- [ ] Design & implementation
- [ ] Management & monitoring

### Lab

Write design doc for HA web app across 2 zones.

---

## 19. Application Monitoring & Observability

Papka: [stages/19-observability/](stages/19-observability/README.md)

### Topics

- [ ] OpenTelemetry
- [ ] Jaeger
- [ ] New Relic
- [ ] Datadog APM
- [ ] Metrics, logs, traces

### Lab

Instrument app with OpenTelemetry, view traces in Jaeger.

---

## 20. Artifact Management

Papka: [stages/20-artifact-management/](stages/20-artifact-management/README.md)

### Topics

- [ ] Artifactory
- [ ] Nexus
- [ ] Cloudsmith
- [ ] GitHub Packages

### Lab

Publish versioned package to self-hosted Nexus.

---

## 21. Security (DevSecOps)

Papka: [stages/21-security/](stages/21-security/README.md)

### Topics

- [ ] Image scanning: Trivy
- [ ] SAST/DAST
- [ ] Policy as code: OPA, Kyverno
- [ ] Least privilege IAM
- [ ] Supply chain: SBOM, cosign

### Lab

Add Trivy + cosign signing to lab 12 pipeline.

---

## 22. Linux Internals & Performance

Papka: [stages/22-linux-internals/](stages/22-linux-internals/README.md)

### Topics

- [ ] Kernel: syscalls, scheduler (CFS/EEVDF), memory mgmt, page cache, OOM killer
- [ ] cgroups v2, namespaces (container asosi)
- [ ] Filesystems: ext4, XFS, overlayfs, inode, fsync semantics
- [ ] Performance: USE method, `perf`, flame graphs, eBPF (`bpftrace`, `bcc`)
- [ ] Network stack tuning: `sysctl`, conntrack, TCP backlog, TIME_WAIT
- [ ] Debug: `strace`, `ltrace`, `lsof`, core dumps, `gdb` basics

### Lab

Load ostida sekin servisni flame graph bilan profil qil, bottleneck top va tuzat.

## 23. Advanced Networking

Papka: [stages/23-advanced-networking/](stages/23-advanced-networking/README.md)

### Topics

- [ ] BGP, anycast, ECMP basics
- [ ] L4 vs L7 load balancing, connection draining
- [ ] CDN, edge caching, cache invalidation
- [ ] DNS at scale: TTL strategy, split-horizon, DNSSEC
- [ ] Kubernetes networking: CNI (Cilium, Calico), kube-proxy vs eBPF, NetworkPolicy
- [ ] VPC design: peering, transit gateway, private link, IPv6

### Lab

Cilium bilan cluster, NetworkPolicy + Hubble orqali trafik ko'rish.

## 24. Kubernetes Deep Dive

Papka: [stages/24-kubernetes-deep-dive/](stages/24-kubernetes-deep-dive/README.md)

### Topics

- [ ] Control plane: etcd, API server, scheduler, controller-manager
- [ ] etcd backup/restore, quorum
- [ ] Operators & CRDs, controller pattern
- [ ] Admission webhooks, Pod Security Standards
- [ ] Resource mgmt: requests/limits, QoS, PDB, priority, eviction
- [ ] Autoscaling: HPA, VPA, Cluster Autoscaler, Karpenter, KEDA
- [ ] Multi-cluster, cluster upgrade strategy
- [ ] Stateful workloads: StatefulSet, CSI, backup (Velero)

### Lab

Oddiy operator yoz (kubebuilder). etcd snapshot olib, clusterni tikla.

## 25. SRE Practices

Papka: [stages/25-sre-practices/](stages/25-sre-practices/README.md)

### Topics

- [ ] SLI / SLO / SLA, error budget policy
- [ ] Alerting: symptom-based, burn-rate alerts, alert fatigue kamaytirish
- [ ] On-call: rotation, runbook, escalation
- [ ] Incident management: roles (IC, comms), severity levels
- [ ] Blameless postmortem
- [ ] Toil o'lchash va avtomatlashtirish
- [ ] Capacity planning, load testing (k6, Locust)

### Lab

Servis uchun SLO + multi-window burn-rate alert. Soxta incident o'tkazib postmortem yoz.

## 26. Reliability & Resilience

Papka: [stages/26-reliability-resilience/](stages/26-reliability-resilience/README.md)

### Topics

- [ ] High availability: multi-AZ, multi-region, active-active vs active-passive
- [ ] Disaster recovery: RPO/RTO, backup test qilish
- [ ] Chaos engineering: Chaos Mesh, Litmus, game days
- [ ] Patterns: retry + backoff + jitter, circuit breaker, timeout, bulkhead, rate limiting
- [ ] Graceful degradation, feature flags
- [ ] Zero-downtime DB migration (expand/contract)

### Lab

Chaos Mesh bilan pod/network fault kirit, tizim qanday tiklanishini o'lcha.

## 27. Databases for Ops

Papka: [stages/27-databases-for-ops/](stages/27-databases-for-ops/README.md)

### Topics

- [ ] PostgreSQL/MySQL: replication, failover (Patroni), connection pooling (PgBouncer)
- [ ] Backup: PITR, WAL archiving
- [ ] Query tuning basics: EXPLAIN, index
- [ ] Redis: persistence, cluster, eviction
- [ ] Message queues: Kafka, RabbitMQ, NATS — ordering, partitions, consumer lag
- [ ] Managed vs self-hosted trade-off

### Lab

Patroni PostgreSQL cluster, leaderni o'ldir, failover vaqtini o'lcha.

## 28. Advanced Security

Papka: [stages/28-advanced-security/](stages/28-advanced-security/README.md)

### Topics

- [ ] Zero trust, mTLS, SPIFFE/SPIRE
- [ ] IAM at scale: SSO, OIDC, workload identity, short-lived credentials
- [ ] Supply chain: SLSA, Sigstore, SBOM, provenance
- [ ] Runtime security: Falco, seccomp, AppArmor
- [ ] Compliance: SOC 2, ISO 27001, PCI-DSS, GDPR asoslari; audit logging
- [ ] Threat modeling (STRIDE)
- [ ] Secret rotation avtomatlashtirish

### Lab

CI OIDC orqali cloudga static key'siz kirsin. Falco rule yozib shubhali exec'ni ushla.

## 29. Platform Engineering

Papka: [stages/29-platform-engineering/](stages/29-platform-engineering/README.md)

### Topics

- [ ] Internal Developer Platform (IDP), golden paths
- [ ] Backstage, service catalog
- [ ] Self-service infra: Crossplane, Terraform modules registry
- [ ] Developer experience metrics: DORA (deploy frequency, lead time, MTTR, change failure rate)
- [ ] Policy guardrails vs gatekeeping

### Lab

Backstage template: bir tugma bilan yangi servis repo + CI + k8s manifest.

## 30. FinOps & Cost

Papka: [stages/30-finops/](stages/30-finops/README.md)

### Topics

- [ ] Cloud billing modeli, tagging strategiyasi
- [ ] Rightsizing, spot/preemptible, reserved/savings plans
- [ ] Kubernetes cost: Kubecost / OpenCost
- [ ] Egress xarajatlari, storage tiering
- [ ] Unit economics: cost per request/customer

### Lab

OpenCost o'rnat, eng qimmat namespace top va 20% tejash rejasini yoz.

## 31. Architecture & System Design

Papka: [stages/31-system-design/](stages/31-system-design/README.md)

### Topics

- [ ] Monolith vs microservices trade-off
- [ ] Event-driven arxitektura, idempotency, exactly-once afsonasi
- [ ] Caching strategiyalari, consistency modellari (CAP, PACELC)
- [ ] Multi-tenancy
- [ ] Migration strategiyalari: strangler fig, lift-and-shift vs re-architect
- [ ] ADR (Architecture Decision Records)

### Lab

Real loyiha uchun 3 ta ADR yoz: variantlar, tanlov, oqibatlar.

## 32. Soft Skills & Leadership

Papka: [stages/32-soft-skills/](stages/32-soft-skills/README.md)

### Topics

- [ ] Design doc / RFC yozish
- [ ] Code review madaniyati, mentorlik
- [ ] Texnik qarzni biznes tiliga o'girish
- [ ] Prioritet: impact vs effort, "yo'q" deyish
- [ ] Stakeholder communication, incident paytida status update
- [ ] Hujjatlashtirish: runbook, onboarding guide
- [ ] Vendor baholash, build vs buy

### Lab

Joriy infra muammosi uchun 2 sahifalik RFC yoz, jamoadan feedback ol.

---

## Senior Checklist (o'z-o'zini baholash)

- [ ] Production incidentni boshqarib, postmortem yozganman
- [ ] Butun tizimni noldan IaC bilan ko'tara olaman
- [ ] DR planni real test qilganman
- [ ] SLO belgilab, error budget asosida qaror qilganman
- [ ] Cloud xarajatini sezilarli kamaytirganman
- [ ] Junior'larni mentorlik qilganman
- [ ] Arxitektura qarorini hujjat bilan himoya qilganman

## Tavsiya Kitoblar

- *Site Reliability Engineering* va *The SRE Workbook* — Google (sre.google'da bepul)
- *The Phoenix Project*, *The DevOps Handbook* — Gene Kim va boshq.
- *Accelerate* — Forsgren, Humble, Kim
- *Designing Data-Intensive Applications* — Martin Kleppmann
- *Systems Performance* — Brendan Gregg
- *Kubernetes in Action* — Marko Lukša
- *Team Topologies* — Skelton, Pais
