
# od-restartweather

A lightweight FiveM resource to **reset and control weather conditions** automatically on server restarts.
Perfect for servers that want consistent weather after every restart.

---

## ✨ Features

* 🔄 Automatically resets weather on server restarts
* ⚙️ Simple configuration via `config.lua`
* 🪶 Lightweight & efficient
* 🎯 Compatible with common frameworks and weather sync resources

---

## 🧩 Framework Compatibility

* [QB-Core](https://github.com/qbcore-framework)
* [ESX](https://github.com/esx-framework)

---

## 🔌 Compatible With

* [qb-weathersync](https://github.com/qbcore-framework/qb-weathersync)

---

## 📦 Requirements

* [txAdmin](https://docs.fivem.net/docs/resources/txAdmin/)

---

## 🚀 Installation

1. Download or clone this repository into your `resources` folder.
2. Add the following line to your `server.cfg`:

   ```cfg
   ensure od-restartweather
   ```

---

## ⚙️ Configuration

All customization can be done in `config.lua`.
You can set:

* Default weather type
* Time and transition behavior
* Additional conditions

---

## 🛠️ Usage

Once installed, the resource works automatically.
On every server restart, it will **apply the weather conditions you configured**.

---

## 🤝 Support

* Found a bug or have a suggestion?
  👉 [Open an issue](../../issues) on the repository.

---

## 📄 License

This project is licensed under the **MIT License**.
Feel free to use and modify, but please give credit.
