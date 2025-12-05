all:
  hosts:
    codeserver:
      ansible_host: ${droplet_ip}
      ansible_user: root
      ansible_ssh_private_key_file: ${ssh_private_key_path}
      ansible_python_interpreter: /usr/bin/python3
      
  vars:
    codeserver_password: "${codeserver_password}"
    code_server_version: "${code_server_version}"
    droplet_ipv4: "${droplet_ip}"