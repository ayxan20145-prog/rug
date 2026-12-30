require "sqlite3"

class Repository
    def initialize()
        if Dir.exist?(".rug")
            print("already initialized\n")
            return
        end

        @db = SQLite3::Database.new(".rug/repository.db")
        @db.execute("PRAGMA foreign_keys = ON")
        @db.execute <<-SQL
            CREATE TABLE commits (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                message TEXT
            );

            CREATE TABLE changes (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                commit_id INTEGER NOT NULL,
                file_path TEXT NOT NULL,
                operation TEXT NOT NULL,
                FOREIGN KEY (commit_id) REFERENCES commits(id)
            );
        SQL
    end
end

repository = nil

if ARGV.empty?()
    print("usage: rug <command>\n");
elsif ARGV[0] == "init"
    repository = Repository.new()
end
