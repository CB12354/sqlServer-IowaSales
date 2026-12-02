**SQL Server Setup Log**
Steps:
- Copied example environment variable file to proper env file
  - `cp .env.example .env`
- Docker memory was already sufficient. Adjusted Docker disk space to be smaller since it was taking up a huge part of the disk
- Installed SQL Server VSCode extension
- Composed the SQL Server from VSCode terminal
  - `docker compose up -d`
- Installed MSSQL tools in CLI
  - I had to reinstall my Xcode CLT to properly install it.
    - `xcode-select --install`
  - `brew tap microsoft/mssql-release https://github.com/Microsoft/homebrew-mssql-release`
  - `brew trust microsoft/mssql-release`
  - `HOMEBREW_EULA_ACCEPT=Y brew install msodbcsql18 mssql-tools18`
- Added SQL tools to system path
  - `echo 'export PATH="$PATH:/opt/homebrew/opt/mssql-tools18/bin"' >> ~/.zshrc`
  - `source ~/.zshrc`
- Added [settings.json](../settings_templates/settings.json) file to .vscode folder to add SQL tools to VSCode path, restarted VSCode from repo folder
- Connected through base terminal to database under user sa (system admin)
  - `sqlcmd -U sa -P "PASSWORD_HERE" -C`
- Tested with `SELECT @@VERSION;`, then `GO`

Install Errors:  
After `sqlcmd` with server not running:

Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Login timeout expired.
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : TCP Provider: Error code 0x2726.
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : A network-related or instance-specific error has occurred while establishing a connection to Cameron-Berrymans-MacBook-Pro.local. Server is not found or not accessible. Check if instance name is correct and if SQL Server is configured to allow remote connections. For more information see SQL Server Books Online..

After `sqlcmd` with server running:

Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Client unable to establish connection because an error was encountered during handshakes before login. Common causes include client attempting to connect to an unsupported version of SQL Server, server too busy to accept new connections or a resource limitation (memory or maximum allowed connections) on the server..
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : TCP Provider: Error code 0x2746.
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Client unable to establish connection.
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Client unable to establish connection due to prelogin failure.

Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : SSL Provider: [error:0A000086:SSL routines::certificate verify failed:self-signed certificate].
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Client unable to establish connection. For solutions related to encryption errors, see https://go.microsoft.com/fwlink/?linkid=2226722.

After `sqlcmd -C`:  
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : SSPI Provider:  The operation or option is not available.
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Cannot generate SSPI context.

Cause: Some of the `sqlcmd` flags, like `-?`, only appear to work in `bash` instead of `zsh`.

After `bash`, then `sqlcmd -P "PASSWORD_HERE" -C`:
Sqlcmd: Error: Microsoft ODBC Driver 18 for SQL Server : Login failed for user 'cameronberryman'..

Cause: Missing username