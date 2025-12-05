source "digitalocean" "mydroplet" {
   api_token = var.DO_TOKEN
   image = "ubuntu-24-04-x64"
   size = "s-2vcpu-4gb"
   region = "sgp1"
   ssh_username = "root"
   snapshot_name = "my-nginx-{{timestamp}}"
}

build {
   sources = [
      "source.digitalocean.mydroplet"
   ]

   provisioner ansible {
      playbook_file = "playbook.yml"
      extra_arguments = [
      "--extra-vars",
      "ansible_python_interpreter=/usr/bin/python3",
      "--extra-vars",
      "code_server_version=${var.code_server_version}",
      # "--extra-vars",
      # "codeserver_password=${var.codeserver_password}"
    ]
   }
}