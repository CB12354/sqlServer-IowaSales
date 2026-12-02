**My notes on SQL Server**
- SQL commands that are manually executed in the editor are executed in batches. Use `GO` to send the group of commands at once. Unlike SQL commands, you don't follow up GO with a semicolon. You can also repeat a set of commands by using `GO n` where n is the number of executions.
- Leave the interactive terminal with `EXIT`.
- Individual users are connected to their logins and granted permissions in different databases through either manual assignment or through *roles*.
  - For example, `sa` is the default user in the `sysadmin` role. Members of `sysadmin` have root permissions through the whole server and can't have their permissions manually altered. In most corporate databases, `sa` is disabled for safety reasons.
  - There are a few pre-made roles, but you can also make your own.
  - It's good practice to design roles with different allowed permissions for members of that role, then add people to that role, instead of assigning specific users permissions.

**My notes on the Transact-SQL (T-SQL) Dialect**

*T-SQL is the dialect of SQL run on MS SQL Server. I'm used to Postgre syntax, since my work so far has been with the in-process database DuckDB.*

Similarities include:
- Like all SQL dialects, single quotes are reserved for string literals.
- You can run SQL files with the `-i` flag for `sqlcmd`.

Differences include:
- `LIMIT n` is replaced with `TOP n`, and comes right after `SELECT` instead of at the end of the query.
- `EXECUTE` can be used to perform either predefined functions or a string version of an SQL query. Operations performed inside of `EXECUTE` are performed [as their own batch](https://www.mssqltips.com/sqlservertip/1822/dynamic-sql-and-ownership-chaining-in-sql-server/) and batch execution rules apply within the command.
- Unlike Postgre, T-SQL doesn't have a for loop. You need to use `WHILE` instead.
- Variables are created with `DECLARE @var TYPE = val` and changed with `SET @var = val`. Variables don't require the @ marker in Postgre and are sometimes declared with the keyword `SET` instead in other dialects.
- T-SQL doesn't have an array or list type. You need temporary tables to loop over anything.
- A `SCHEMA` is essentially a folder. It doesn't define how the data inside of it is structured, that's done by tables.
  - One of a schema's primary uses is for *security mangement.* You can allow specific users to have certain allowed permissions in given schemas. For example, you can have an analyst able to *select* data but not to *modify* it.