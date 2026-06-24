# PostgreSQL Docker 快速啟動指南

這是一個使用 Docker Compose 建立的 PostgreSQL 容器化環境。

## 啟動前準備

1. **建立共享網路 (`shared-net`)**
   > [!IMPORTANT]
   > 為了讓其他容器 (例如後端應用程式或其他服務) 能夠透過相同網路快速存取這個 PostgreSQL 資料庫，本專案預設使用了一個外部網路 `shared-net`。
   
   在啟動之前，請務必先在終端機執行以下指令建立該網路（若尚未建立）：
   ```bash
   docker network create shared-net
   ```

2. **設定環境變數**
   請複製預設的環境變數範例檔 `.env.example` 並將其重新命名為 `.env`：
   ```bash
   cp .env.example .env
   ```
   接著開啟 `.env` 檔案，您可以根據需求修改以下設定檔內容：
   - `POSTGRES_USER`: 資料庫超級管理員帳號
   - `POSTGRES_PASSWORD`: 資料庫密碼
   - `POSTGRES_DB`: 啟動時預設建立的資料庫名稱
   - `POSTGRES_EXTERNAL_PORT`: 供外部主機連線的 Port (預設 `5432`)
   - `POSTGRES_INTERNAL_PORT`: 容器內部監聽的 Port (預設 `5432`)

3. **資料與設定檔持久化**
   > [!NOTE]
   > 本環境已經設定好資料持久化。當容器啟動後，當前目錄會自動產生 `postgres_data` 與 `postgres_config` 兩個資料夾。
   > - `postgres_data/`：用來存放實際的資料庫檔案。即使刪除容器，只要這個資料夾還在，資料就不會遺失。
   > - `postgres_config/`：用來存放 PostgreSQL 的設定檔，您可以將自訂的 `.conf` 檔放在這裡掛載進去。

---

## 快速啟動與管理

我們提供了一個快捷腳本幫助您快速管理容器，Windows 使用者請執行 `run.bat`，Linux/Mac 使用者請執行 `./run.sh`。

**啟動步驟：**
1. 開啟終端機並執行腳本：
   ```bash
   ./run.bat
   ```
   *(Linux/Mac 請輸入 `./run.sh`)*
   
2. 當畫面提示 `Enter command:` 時，輸入 `up`：
   ```text
   Enter command: up
   ```

執行完畢後，PostgreSQL 就會在背景啟動了！

### 其他快捷指令清單

在執行 `run.bat` 或 `run.sh` 時，您還可以輸入以下指令來管理容器：

- `build`：重新建置 Docker image（不使用快取）。
- `up`：在背景啟動容器。
- `down`：停止並移除容器與相關網路。
- `start`：啟動已建立但停止的容器。
- `stop`：暫停運行中的容器。
- `logs`：查看 PostgreSQL 容器的即時日誌。
- `restart`：重新啟動 PostgreSQL 容器。
- `migrate`：自動套用 `.env` 中的帳號密碼，進入 PostgreSQL 的命令列（`psql`）操作資料庫。
- `exec`：進入容器內的 Shell 終端機。
- `uproot`：執行當前目錄下的 `init.sql`（若有的話）來進行資料庫初始化。
