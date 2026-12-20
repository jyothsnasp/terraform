pipeline {
    agent any

    parameters {
        choice(name: 'ENVIRONMENT', choices: ['Dev', 'UAT', 'Prod'])
    }

    stages {
        stage('Inject Variables') {
            steps {
                writeFile file: 'jenkins.auto.tfvars',
                          text: "environment = \"${params.ENVIRONMENT}\""
                sh 'cat jenkins.auto.tfvars'
            }
        }

        stage('Init') {
            steps {
                sh 'terraform init'
            }
        }

        stage('Plan') {
            steps {
                sh 'terraform plan -input=false'
            }
        }
    }
}
