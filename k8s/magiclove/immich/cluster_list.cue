package immich

import (
	cnpgv1 "github.com/cloudnative-pg/cloudnative-pg/api/v1"
	v1 "k8s.io/api/core/v1"
)

#ClusterList: cnpgv1.#ClusterList & {
	apiVersion: "postgresql.cnpg.io/v1"
	kind:       "ClusterList"
	items: [...{
		apiVersion: "postgresql.cnpg.io/v1"
		kind:       "Cluster"
	}]
}

#ClusterList: items: [{
	metadata: name: "immich-pg-db"
	spec: {
		imageName: "ghcr.io/tensorchord/cloudnative-vectorchord:16.15-1.1.1@sha256:f5a17fa05faf25e81304ee95e9f920d8ae077ac4a4ef0a1251e09c7197cbb236"
		instances: 1
		postgresql: shared_preload_libraries: ["vchord.so"]
		superuserSecret: name: "immich-pg-db-credentials"
		enableSuperuserAccess: true
		storage: {
			storageClass: "rook-ceph-nvme"
			size:         "8Gi"
		}
		resources: limits: {
			(v1.#ResourceCPU):    "1"
			(v1.#ResourceMemory): "1Gi"
		}
	}
}]
