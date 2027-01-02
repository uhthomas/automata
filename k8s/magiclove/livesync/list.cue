package livesync

import (
	"list"

	"k8s.io/api/core/v1"

	"github.com/uhthomas/automata/tools"
)

#Name:      "couchdb"
#Namespace: "livesync"

// renovate: datasource=docker depName=couchdb
#Version: "3.5.4"

_image: tools.#Image & {
	name:   "couchdb"
	tag:    "3.5.4"
	digest: "sha256:5f8a06dd9abc87a90bebd86aee882d402314d68ebc3149b916f82677d63ade8e"
}

_image: tag: #Version

#List: v1.#List & {
	apiVersion: "v1"
	kind:       "List"
	items: [...{
		metadata: {
			name:      string | *#Name
			namespace: #Namespace
			labels: {
				"app.kubernetes.io/name":    #Name
				"app.kubernetes.io/version": #Version
			}
		}
	}]
}

#List: items: list.Concat(_items)

_items: [
	#ConfigMapList.items,
	#DeploymentList.items,
	#ExternalSecretList.items,
	#ListenerSetList.items,
	#HTTPRouteList.items,
	#NamespaceList.items,
	#PasswordList.items,
	#PersistentVolumeClaimList.items,
	#ServiceList.items,
]
