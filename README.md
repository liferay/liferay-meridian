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

When finished, access your Liferay DXP instance by going to `localhost:8080` in your browser.

## Meridian site setup

### Build & Deploy

1. From the workspace root:

    ```
    blade gw deploy
    ```

1. Confirm the deployment in your Liferay instance's console:
    1. **Theme CSS Client Extension**
        ```
        STARTED liferaymeridianthemecss_7.4.13
        ```
    1. **Theme Spritemap Client Extension**
        ```
        STARTED liferaymeridianthemespritemap_7.4.13
        ```
    1. **Theme Favicon Client Extension**
        ```
        STARTED liferaymeridianthemefavicon_7.4.13
        ```
    1. **Site Initializer Client Extension**
        ```
        STARTED liferaymeridiansiteinitializer_7.4.13
        ```

### Apply client extensions to all pages

1. Log in to Liferay.
1. Go to `localhost:8080/web/meridian`.
1. Open **Site Menu**, expand **Site Builder**, and click **Pages**.
1. Click **Options** → **Configuration**.
    1. **Theme Favicon Client Extension**
        1. In the **Favicon** section, click Change Favicon.
        1. Click Client Extensions and select the deployed favicon, _Liferay Meridian Theme Favicon_.
    1. **Theme CSS Client Extension**
        1. In the **Theme CSS Client Extension** section, click Add.
        1. Select the deployed theme css, _Liferay Meridian Theme CSS_.
    1. **Theme Spritemap Client Extension**
        1. In the **Theme Sprite Map Client Extension** section, click Add.
        1. Select the deployed spritemap, _Liferay Meridian Theme Spritemap_.

> [!NOTE]
> Click [here](https://learn.liferay.com/w/dxp/development/customizing-liferays-look-and-feel) to learn more about customizing Liferay's look and feel.
