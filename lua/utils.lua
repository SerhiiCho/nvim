local M = {}

function M.intelephense_include_paths()
    local cwd = vim.fn.getcwd()
    local wp_file = cwd .. '/wordpress/wp-config.php'

    if vim.fn.filereadable(wp_file) == 1 then
        return {
            vim.fn.resolve(cwd .. "/../wordpress/wp-includes"),
            vim.fn.resolve(cwd .. "/../wordpress/wp-admin")
        }
    end

    return {}
end

function M.wordpress_stubs()
    local cwd = vim.fn.getcwd()
    local path_parts = vim.split(cwd, "/", { trimempty = true })

    if path_parts[#path_parts - 2] == "wp-content" then
        return {
            "apache",
            "bcmath",
            "bz2",
            "calendar",
            "com_dotnet",
            "Core",
            "ctype",
            "curl",
            "date",
            "dba",
            "dom",
            "enchant",
            "exif",
            "FFI",
            "fileinfo",
            "filter",
            "fpm",
            "ftp",
            "gd",
            "gettext",
            "gmp",
            "hash",
            "iconv",
            "imap",
            "intl",
            "json",
            "ldap",
            "libxml",
            "mbstring",
            "meta",
            "mysqli",
            "oci8",
            "odbc",
            "openssl",
            "pcntl",
            "pcre",
            "PDO",
            "pdo_ibm",
            "pdo_mysql",
            "pdo_pgsql",
            "pdo_sqlite",
            "pgsql",
            "Phar",
            "posix",
            "pspell",
            "readline",
            "Reflection",
            "session",
            "shmop",
            "SimpleXML",
            "snmp",
            "soap",
            "sockets",
            "sodium",
            "SPL",
            "sqlite3",
            "standard",
            "superglobals",
            "sysvmsg",
            "sysvsem",
            "sysvshm",
            "tidy",
            "tokenizer",
            "xml",
            "xmlreader",
            "xmlrpc",
            "xmlwriter",
            "xsl",
            "Zend OPcache",
            "zip",
            "zlib",
            "wordpress",
        }
    end

    return nil
end

--- @return string
function M.get_file_content(path)
    local f = assert(io.open(path, "rb"))
    local content = f:read("*a")
    f:close()

    local output = string.gsub(content, "%s+", "")
    return output
end

--- @return string
function M.get_intelephense_license()
    local path = os.getenv("HOME") .. "/.secrets/intelephense-license"
    return M.get_file_content(path)
end

--- @param name "Linux"|"Darwin"
--- @return boolean
function M.is_os(name)
    return name == vim.loop.os_uname().sysname
end

return M
