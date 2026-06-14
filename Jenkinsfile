Pipeline{
    agent any
Stages{
    Stage{'Build'}
    {
        steps{
        echo 'Building the Docker image...'
        docker build -t java-hello . 
        }   
    }
    Stage{'run'}
    {
        steps{
            echo 'Running the Docker image...'
        docker run --rm java-hello
        }
    }
}
}