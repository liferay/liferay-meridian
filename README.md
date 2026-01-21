# Building Enterprise Websites with Liferay

## Setting up environments

Here are some instructions to prepare your environment to start your local Liferay environment.

1. Clone the repository to your computer.

    ```
    git clone https://github.com/liferay/liferay-meridian.git
    ```

    Once cloned, navigate into the project's folder.

    ```
    cd liferay-meridian
    ```

1. Perform a git fetch, a day before the training starts, to ensure you have the latest version.

    ```
    git fetch origin
    ```

1. Checkout the master branch.

    ```
    git checkout master
    ```

1. To ensure you have the most recent content for master branch, run the following command.

    ```
    git pull origin master
    ```

1. In the terminal, navigate to the root folder of the repository and run the following command.

    ```
    cd liferay-meridian
    ```

    ```
    blade gw initBundle
    ```

    Or

    ```
    ./gradlew initBundle
    ```

1. After a successful build, run the 'blade server run' command to start your server.

    ```
    blade server run
    ```

    In case you don't have blade installed, run the following command from the workspace's root folder.

    ```
    ./bundles/tomcat/bin/catalina.sh run
    ```

Now, a clean Liferay environment should have started.

1. When finished, access your Liferay DXP instance by going to `localhost:8080` in your browser.

And voilà!
