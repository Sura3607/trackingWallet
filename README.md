# trackingWallet

trackingWallet is my personal fork of [ezBookkeeping](https://github.com/mayswind/ezbookkeeping), a self-hosted personal finance app originally developed by MaysWind and its contributors. I maintain this fork primarily for my own use and adapt it to how I track expenses and run the app.

This is not the official ezBookkeeping repository. For the original project, its releases, and its documentation, see [ezBookkeeping upstream](https://github.com/mayswind/ezbookkeeping).

## What I use it for

- Track income, expenses, and transfers across accounts.
- Run the app on Windows with Docker and WSL.
- Use the web app in desktop and mobile browsers, including on iPhone and Android. The mobile experience is web/PWA, not a separate native app.

## Run locally on Windows

With Docker and Docker Compose available in a WSL distribution named `docker-host`, open PowerShell in the repository root:

```powershell
.\wallet-docker.ps1 build
.\wallet-docker.ps1 start
```

Open [http://localhost:8080](http://localhost:8080) on the Windows host. Run `.\wallet-docker.ps1 stop` to stop the app. Compose keeps data, attachments, and logs in named volumes.

The default Compose setup only listens on the Windows host. To use the app from a phone, you need a deployment that the phone can reach; `localhost` on the phone does not point to the Windows host.

## Build and develop

For native Windows builds, local development, and backend/frontend tests, see the [repository development guide](AGENTS.md).

## Credits and license

Thanks to MaysWind and the [ezBookkeeping contributors](https://github.com/mayswind/ezbookkeeping/graphs/contributors) for the original app and its translations. This repository retains the upstream copyright notice and [MIT license](LICENSE).
