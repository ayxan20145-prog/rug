if ARGV.empty?()
    print("usage: rug <command>\n");
elsif ARGV[0] == "init"
    Dir.mkdir(".rug") unless Dir.exist?(".rug")
end
