vim.filetype.add({
    filename = {
        ["default.conf"] = "nginx",
        ["nginx.conf"] = "nginx",
        ["ssl.conf"] = "nginx",
        ["proxy-headers.conf"] = "nginx",
    },
    extension = {
        riot = "html",
    }
})
