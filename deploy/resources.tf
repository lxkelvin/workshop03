
// Lookup snapshot
data "digitalocean_image" "codeserver" {
   name = "my-nginx-1764918853"
}

data "digitalocean_ssh_key" "mykey" {
  name = var.DO_SSH_PUB_KEY
}
resource "digitalocean_droplet" "codeserver" {
   name = "my-codeserver"
   // Use the snapshot as your image
   image = data.digitalocean_image.codeserver.id
   size = var.DO_SIZE
   region = var.DO_REGION

   ssh_keys = [ data.digitalocean_ssh_key.mykey.id ]

   connection {
     type = "ssh"
     user = "root"
     private_key = file(var.DO_SSH_PRIV_KEY)
     host = self.ipv4_address
   }

   provisioner "remote-exec" {
      inline = [  
         "sed -i 's/__password_placeholder_/${var.CS_PASSWORD}/' /lib/systemd/system/code-server.service",
         "sed -i 's/__ipv4_placeholder__/${var.CS_DOMAIN_NAME}.nip.io/' /etc/nginx/sites-available/code-server.conf",
         "systemctl daemon-reload",
         "systemctl restart code-server.service",
         "systemctl restart nginx"
      ]
   }
}


output codeserver_ip {
   value = digitalocean_droplet.codeserver.ipv4_address
}
