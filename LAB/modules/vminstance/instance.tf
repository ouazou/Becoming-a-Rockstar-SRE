resource "google_compute_instance" "vm" {
  name         = "${format("%s","vm-${var.vpc_name}${var.subnet_suffix}-1")}"
  machine_type  = "f1-micro"
  zone          =   "${format("%s","${var.region_name}-${var.zone}")}"
  tags          =  "${var.vm_tags}"
  boot_disk {
    initialize_params {
      image     =  "debian-cloud/debian-9"     
    }
  }
labels = {
      webserver =  "true"     
    }
metadata = {
        startup-script = <<SCRIPT
        apt-get -y update
        apt-get -y install traceroute
        apt-get -y install apache2
        export HOSTNAME=$(hostname | tr -d '\n')
        export PRIVATE_IP=$(curl -sf -H 'Metadata-Flavor:Google' http://metadata/computeMetadata/v1/instance/network-interfaces/0/ip | tr -d '\n')
        cat <<EOF> /var/www/html/index.html
        <html>
            <body>
                <h2>Welcome to your YCIT-018 Lab Project: $HOSTNAME - $PRIVATE_IP</h2>
                
                <h4>Your Requirement seems to be working</h4>
            </body>
        </html>
        SCRIPT
    } 
network_interface {
    network      =  "${var.vpc_network_self_link}"
    subnetwork = "${var.private_subnet_name}"
    dynamic "access_config" {
    for_each = var.externalIp ? [true] : []
    content {
      // Ephemeral IP
      }
    
    }
  }
}