# argocd-instance

![Version: 0.29.0](https://img.shields.io/badge/Version-0.29.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: v3.3.19](https://img.shields.io/badge/AppVersion-v3.3.19-informational?style=flat-square)

A Helm chart that configures Argo CD.

## Prerequisites

- Kubernetes 1.28+
- Helm v3.19.0+

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| argocdInstance.applicationInstanceLabelKey | string | `"platform.ssc-spc.gc.ca/application-name"` |  |
| argocdInstance.applicationSet.resources | object | `{}` |  |
| argocdInstance.applicationSet.scmProviders | list | `[]` |  |
| argocdInstance.applicationSet.setTokenRefStrictMode | bool | `true` |  |
| argocdInstance.applicationSet.sourceNamespaces | list | `[]` |  |
| argocdInstance.applicationSet.volumeMounts | list | `[]` |  |
| argocdInstance.applicationSet.volumes | list | `[]` |  |
| argocdInstance.argocdVaultPlugin.configMapName | string | `"cmp-plugin"` |  |
| argocdInstance.argocdVaultPlugin.enabled | bool | `true` |  |
| argocdInstance.argocdVaultPlugin.env.ARGOCD_ENV_AVP_TYPE | string | `""` |  |
| argocdInstance.argocdVaultPlugin.image.name | string | `"argocd-repo-server"` |  |
| argocdInstance.argocdVaultPlugin.image.version | string | `"main"` |  |
| argocdInstance.argocdVaultPlugin.imageRegistry.host | string | `"ghcr.io"` |  |
| argocdInstance.argocdVaultPlugin.imageRegistry.repository | string | `"gccloudone-aurora"` |  |
| argocdInstance.certificate.clusterIssuer | string | `"letsencrypt"` |  |
| argocdInstance.certificate.selfSigned | bool | `false` |  |
| argocdInstance.controller.resources | object | `{}` |  |
| argocdInstance.dex.google.clientID | string | `""` |  |
| argocdInstance.dex.google.clientSecret | string | `""` |  |
| argocdInstance.disableAdmin | bool | `false` |  |
| argocdInstance.gateway.class | string | `""` |  |
| argocdInstance.gateway.enabled | bool | `false` |  |
| argocdInstance.gateway.iapClientID | string | `""` |  |
| argocdInstance.gateway.iapClientSecret | string | `""` |  |
| argocdInstance.gateway.ipName | string | `""` |  |
| argocdInstance.globalProjects | list | `[]` |  |
| argocdInstance.image.name | string | `"argoproj/argocd"` |  |
| argocdInstance.image.version | string | `"v3.3.19"` |  |
| argocdInstance.imageRegistry.host | string | `"quay.io"` |  |
| argocdInstance.imageRegistry.repository | string | `""` |  |
| argocdInstance.ingressDomain | string | `""` |  |
| argocdInstance.logLevel | string | `"info"` |  |
| argocdInstance.metrics.serviceMonitor.enabled | bool | `true` |  |
| argocdInstance.metrics.serviceMonitor.interval | string | `"30s"` |  |
| argocdInstance.nodeSelector | object | `{}` |  |
| argocdInstance.notifications.enabled | bool | `false` |  |
| argocdInstance.oidcAuthSP.clientID | string | `""` |  |
| argocdInstance.oidcAuthSP.clientSecret | string | `""` |  |
| argocdInstance.oidcAuthSP.tenantID | string | `""` |  |
| argocdInstance.redis.image.name | string | `"redis"` |  |
| argocdInstance.redis.image.version | string | `"8.2.3-alpine"` |  |
| argocdInstance.redis.imageRegistry.host | string | `"docker.io"` |  |
| argocdInstance.redis.imageRegistry.repository | string | `""` |  |
| argocdInstance.redis.resources | object | `{}` |  |
| argocdInstance.repo.extraRepoCommandArgs[0] | string | `"--parallelismlimit"` |  |
| argocdInstance.repo.extraRepoCommandArgs[1] | string | `"10"` |  |
| argocdInstance.repo.labels | object | `{}` |  |
| argocdInstance.repo.mountSAToken | bool | `false` | Mount the repo-server's service account token (for example for the AVP kubernetessecret backend). Also uses the argocd-repo-server service account. |
| argocdInstance.repo.resources | object | `{}` |  |
| argocdInstance.repo.serviceAccountAnnotations | object | `{}` |  |
| argocdInstance.server.autoscale.enabled | bool | `false` |  |
| argocdInstance.server.resources | object | `{}` |  |
| argocdInstance.server.service.type | string | `"NodePort"` |  |
| argocdInstance.sourceNamespaces | list | `[]` |  |
| argocdInstance.tolerations | list | `[]` |  |
| netpol.enabled | bool | `false` |  |
| provider | string | `"azure"` |  |
| register.clusters | object | `{}` |  |
| register.repositories | object | `{}` |  |
| register.repositoryCreds | object | `{}` |  |
