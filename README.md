# Deploying a MERN Application on Microsoft Azure Using Terraform and Ansible

This project demonstrates how I deployed a MERN (MongoDB, Express.js, React.js, Node.js) application on Microsoft Azure using Terraform and Ansible.

The main goal was to automate the infrastructure setup and application deployment instead of configuring everything manually.

I used Terraform to create the Azure infrastructure and Ansible to configure the virtual machines, install the required software, secure MongoDB, and deploy the frontend and backend.

## Project Architecture

The application is deployed across two Azure virtual machines:

- **Web VM:** Hosts the React frontend, Node.js backend, and Nginx.
- **Database VM:** Hosts MongoDB in a private subnet and is not directly exposed to the internet.

```mermaid
flowchart TD
    A[User / Browser] --> B[Azure Public IP]
    B --> C[Nginx on Web VM]
    C --> D[React Frontend]
    C --> E[Node.js / Express Backend]
    E -->|Private Network| F[MongoDB on Database VM]

    G[Terraform] --> H[Azure Infrastructure]
    I[Ansible] --> J[Web VM Configuration]
    I --> K[Database VM Configuration]
```

## Technologies Used

| Area | Technologies |
|---|---|
| Cloud | Microsoft Azure |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Frontend | React.js |
| Backend | Node.js, Express.js |
| Database | MongoDB |
| Web Server | Nginx |
| Operating System | Ubuntu 22.04 LTS |
| Version Control | Git, GitHub |

## Azure Infrastructure

I created the infrastructure using Terraform.

The deployment includes:

- Azure Resource Group
- Virtual Network and separate subnets
- Linux Virtual Machines for the web and database tiers
- Network Security Groups
- Public IP for the web VM
- Private communication between the application and database VMs
- NAT Gateway for outbound connectivity from the private subnet

The database VM does not have a public IP. Database access is restricted to the application network.

## Project Structure

```text
DeployingMernApplicationUsingTerraformAndAnsible/
│
├── ansible/
│   ├── group_vars/
│   │   ├── all.yml
│   │   └── database.yml
│   ├── playbooks/
│   │   ├── setup-web.yml
│   │   ├── setup-database.yml
│   │   ├── configure-mongodb-users.yml
│   │   ├── secure-mongodb.yml
│   │   ├── deploy-backend.yml
│   │   └── deploy-frontend.yml
│   ├── inventory.ini
│   └── ansible.cfg
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── networking.tf
│   ├── security.tf
│   ├── compute.tf
│   └── outputs.tf
│
├── backend/
├── frontend/
├── .gitignore
└── README.md
```

## Deployment Steps

### 1. Clone the repository

```bash
git clone https://github.com/yuveshbajpai/DeployingMernApplicationUsingTerraformAndAnsible.git

cd DeployingMernApplicationUsingTerraformAndAnsible
```

### 2. Provision Azure infrastructure using Terraform

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the infrastructure plan:

```bash
terraform plan
```

Create the Azure resources:

```bash
terraform apply
```

After successful provisioning, Terraform provides the public and private IP addresses of the virtual machines.

### 3. Configure the virtual machines using Ansible

Navigate to the Ansible directory:

```bash
cd ../ansible
```

Make sure the inventory contains the correct VM addresses and that your SSH key is available.

Start the SSH agent and add your private key:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_rsa
```

The Ansible Vault files contain encrypted configuration and credentials. Run playbooks with the Vault password prompt.

For example:

```bash
ansible-playbook -i inventory.ini playbooks/setup-database.yml --ask-vault-pass
```

Configure the web server:

```bash
ansible-playbook -i inventory.ini playbooks/setup-web.yml --ask-vault-pass
```

The remaining playbooks handle MongoDB user configuration, database security, and frontend/backend deployment.

### 4. Application deployment

Ansible automates the application setup and deployment.

**Backend:**
- Installs and configures Node.js.
- Deploys the Express application.
- Configures the MongoDB connection.
- Runs the backend using a systemd service.

**Frontend:**
- Builds the React application.
- Deploys the production build to the web VM.
- Configures Nginx to serve the frontend.
- Configures Nginx to forward API requests to the backend.

## Security Considerations

Security was considered during infrastructure provisioning and application deployment.

- MongoDB runs on a private VM without a public IP.
- Database traffic is restricted through network security rules.
- SSH access is restricted to an approved source IP.
- MongoDB authentication is enabled.
- Application credentials are managed using Ansible Vault.
- Terraform state, Terraform variables, and plan files are excluded from Git.
- The frontend and backend communicate through Nginx.

**Important:** The encrypted Ansible Vault files can be committed, but never upload their decrypted contents, private SSH keys, passwords, or other secrets.

## Deployment Verification

After deployment, I verified the application by checking:

- The React frontend loads through the Azure public IP.
- The backend API responds successfully.
- The backend establishes a connection with MongoDB.
- Application data can be created and retrieved.
- Image uploads work correctly.
- Uploaded images remain accessible after restarting the backend service.

The backend health endpoint returned:

```json
{
  "status": "ok",
  "db": "connected"
}
```

## Application

The application was deployed successfully on Azure.

**Application URL:** http://20.204.118.106

*Note: This address is the public IP used during deployment. It may change if the Azure public IP resource is recreated.*

## Future Improvements

Some improvements I would like to implement next:

- Configure HTTPS using an SSL certificate.
- Set up a remote Terraform backend for state management.
- Implement a complete CI/CD pipeline.
- Add application monitoring and centralized logging.
- Configure automated database backups.

## What I Learned

Through this project, I got practical experience with:

- Provisioning Azure infrastructure using Terraform.
- Managing multiple Linux VMs using Ansible.
- Deploying a full-stack MERN application.
- Configuring private networking and network security rules.
- Securing MongoDB with authentication.
- Managing application configuration and secrets.
- Troubleshooting deployment and application connectivity issues.

## Author

**Yuvesh Bajpai**

GitHub: https://github.com/yuveshbajpai

LinkedIn: https://linkedin.com/in/yuvesh-bajpai-46b572221

---

This project was built as a hands-on exercise to understand how infrastructure automation and configuration management work together when deploying a real application on the cloud.