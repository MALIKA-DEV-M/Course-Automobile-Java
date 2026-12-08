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

        
    }
}
