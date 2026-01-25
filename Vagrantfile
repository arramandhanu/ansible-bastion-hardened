# Vagrantfile for local testing
# Usage: vagrant up

Vagrant.configure("2") do |config|
  
  # Ubuntu test box
  config.vm.define "ubuntu" do |ubuntu|
    ubuntu.vm.box = "ubuntu/jammy64"
    ubuntu.vm.hostname = "bastion-ubuntu"
    ubuntu.vm.network "private_network", ip: "192.168.56.10"
    
    ubuntu.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
    end
  end

  # Rocky Linux test box (RHEL-compatible)
  config.vm.define "rocky" do |rocky|
    rocky.vm.box = "rockylinux/9"
    rocky.vm.hostname = "bastion-rocky"
    rocky.vm.network "private_network", ip: "192.168.56.11"
    
    rocky.vm.provider "virtualbox" do |vb|
      vb.memory = "1024"
      vb.cpus = 1
    end
  end

  # Common provisioning
  config.vm.provision "shell", inline: <<-SHELL
    # Create ansible user
    useradd -m -s /bin/bash ansible
    echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible
    mkdir -p /home/ansible/.ssh
    chmod 700 /home/ansible/.ssh
    chown -R ansible:ansible /home/ansible/.ssh
  SHELL

end
