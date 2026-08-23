p_rgs = {
     rg1 = {

            name = "RG-frontend"
            location = "Westus"

     }

}

p_vnet = {

    vnet1 = {

        name = "vnet-frontend"
        location = "westus"
        resource_group_name = "RG-frontend"
        address_space = ["10.0.0.0/16"]
    }
}


 p_sbnet = {

    sbnet1 = {

        name = "sbnet-frontend"
        resource_group_name = "RG-frontend"
        virtual_network_name = "vnet-frontend"
        address_prefixes = ["10.0.1.0/24"]
    }

     sbnet2 = {

        name = "sbnet-backend"
        resource_group_name = "RG-frontend"
        virtual_network_name = "vnet-frontend"
        address_prefixes = ["10.0.2.0/24"]
    }

 }  


 p_pip ={

    pip1 = {

        name = "pip-frontend"
        location = "westus"
        resource_group_name = "RG-frontend"
        allocation_method = "Static"


    }

    pip2 = {

        name = "pip-backend"
        location = "westus"
        resource_group_name = "RG-frontend"
        allocation_method = "Static"

        
    }
 }

 p_nic = {

    nic1 = {

        name = "nic-frontend"
        location = "westus"
        resource_group_name = "RG-frontend"
        configname = "configure"
        private_ip_address_allocation = "Dynamic"
        subnet_name = "sbnet-frontend"
        virtual_network_name = "vnet-frontend"
        public_ip = "pip-frontend"
    }


     nic2 = {

        name = "nic-backend"
        location = "westus"
        resource_group_name = "RG-frontend"
        configname = "configure"
        private_ip_address_allocation = "Dynamic"
        subnet_name = "sbnet-backend"
        virtual_network_name = "vnet-frontend"
        public_ip = "pip-backend"
    }
 }

        