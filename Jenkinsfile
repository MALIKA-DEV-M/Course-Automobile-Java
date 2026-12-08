pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                sh 'mkdir -p bin'
                sh 'javac -d bin -sourcepath src:test src/courseauto/Main.java test/courseauto/TestCourseAutomobile.java'
            }
        }

        stage('Test') {
            steps {
                // Exécute les 6 tests automatisés (renvoie un code != 0 si un test échoue)
                sh 'java -cp bin courseauto.TestCourseAutomobile'
            }
        }

        stage('Deploy Docker') {
            steps {
                // Construit l'image et exécute la simulation en conteneur uniquement si les tests passent
                sh 'docker build -t course-automobile .'
                sh 'docker run --rm course-automobile'
            }
        }
 
    }
}
