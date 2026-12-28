pipeline {
    agent any

    stages {
        stage('git checkout') {
            steps {
                echo 'Cloning the git project Repo'
				git branch: 'main', 
					url: 'https://github.com/Swapnasri18/swapnasri18d.git'
            }
        }
	
        stage('Build Artifact') {
            steps {
                echo 'Building the Artifact using maven'
				sh 'mvn clean install'
            }
        }
	
        stage('Deploy') {
            steps {
                echo 'Deploying to tomcat'
				deploy adapters: [tomcat9(alternativeDeploymentContext: '', 
				credentialsId: '0ebd2c0a-9b38-45cb-b0af-a93ce765ce77', 
				path: '', 
				url: 'http://ec2-3-27-32-241.ap-southeast-2.compute.amazonaws.com:8090/')], 
				contextPath: 'Mahanvi_closet', 
				onFailure: false, 
				war: '**/*.war'
            }
        }
	}
}
