#====================================================================
# 1. Commencer par configurer un VPC
#====================================================================
resource "google_compute_network" "vpc_network" {
  name = "td-vpc"
}

#====================================================================
# 2. Ajouter ensuite une instance de Compute Engine dans ce VPC
#====================================================================
#Pour déclarer une VM il faut minimum quatre informations : nom ; taille(machine_type càd nb processeur et quantité de mémoire); zone; disque de démarrage et système d'exploitation

resource "google_compute_instance" "vm" {
  count        = 2                                                  # 5. créer 2 machine identiques
  name         = "td-vm-${count.index}"                             # ajout du parametre count.index pour la numérotation
  machine_type = "e2-micro"                                         # la plus petite machine (2 vCPU partagés, 1 Go de RAM)
  zone         = "europe-west1-b"                                   # une zone de la région europe-west1 (Belgique)

  # Le disque de démarrage, avec le système d'exploitation
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"                              # Linux Debian 12, image officielle de Google
    }
  }

  network_interface {                                               # La carte réseau : on branche la VM sur notre VPC
    network = google_compute_network.vpc_network.id

    access_config {
      # Bloc vide = Google attribue une adresse IP publique à la VM
    }
  }
}


#====================================================================
# 3. Également dans ce VPC, ajouter une base de donnée.
#====================================================================
resource "google_sql_database_instance" "main" {
  name             = "main-instance"
  database_version = "POSTGRES_15"
  region           = "us-central1"

  settings {
    # Second-generation instance tiers are based on the machine
    # type. See argument reference below.
    tier = "db-f1-micro"
    ip_configuration{                                               # on ajoute ce parametre pour e relier avec le VPC
        private_network = google_compute_network.vpc_network.id
    }
  }
}


#====================================================================
# 4. Ajouter une entrer DNS
#====================================================================
resource "google_dns_record_set" "exemple" {
    managed_zone = "kiowy.com"
    name         = "www.kiowy.com."
    type         = "A"
    rrdatas      = ["192.0.2.1"]
}

