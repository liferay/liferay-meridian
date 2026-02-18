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

And voilà!

## Build & Deploy

### 1. Theme CSS Client Extension

1. From the workspace root:

    ```
    blade gw deploy
    ```

   Or deploy only the extension:
   
   ```
   cd client-extensions/liferay-meridian-theme-css
   blade gw deploy
    ```
1. Confirm the deployment in your Liferay instance's console:

    ```
    STARTED liferaymeridianthemecss_7.4.13
    ```
1. Using Theme CSS Client Extension
   1. Log in to Liferay.
   1. Open <b>Site Menu</b>, expand <b>Site Builder</b>, and click <b>Pages</b>.
   1. Click <b>Options</b> → <b>Configuration</b>.
   1. In the <b>Theme CSS Client Extension</b> section, click Add.
   1. Select the deployed theme css, <i>Liferay Meridian Theme CSS</i>.

> [!NOTE]
> Click [here](https://learn.liferay.com/w/dxp/development/customizing-liferays-look-and-feel/using-a-theme-css-client-extension) to learn more about using a Theme CSS Client Extension.

### 2. Theme Spritemap Client Extension

1. From the workspace root:

    ```
    blade gw deploy
    ```

   Or deploy only the extension:
   
   ```
   cd client-extensions/liferay-meridian-theme-spritemap
   blade gw deploy
    ```
1. Confirm the deployment in your Liferay instance's console:

    ```
    STARTED liferaymeridianthemespritemap_7.4.13
    ```
1. Using Theme Spritemap Client Extension
   1. Log in to Liferay.
   1. Open <b>Site Menu</b>, expand <b>Site Builder</b>, and click <b>Pages</b>.
   1. Click <b>Options</b> → <b>Configuration</b>.
   1. In the <b>Theme Sprite Map Client Extension</b> section, click Add.
   1. Select the deployed spritemap, <i>Liferay Meridian Theme Spritemap</i>.

> [!NOTE]
> Click [here](https://learn.liferay.com/w/dxp/development/customizing-liferays-look-and-feel/using-a-theme-spritemap-client-extension) to learn more about using a Theme CSS Client Extension.

