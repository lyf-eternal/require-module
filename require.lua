local HttpService = game:GetService("HttpService")

local Module = {}

function Module.require(url, token)
    local headers = {["User-Agent"] = "Roblox"}

    if token then
        headers["Authorization"] = "Bearer " .. token
    end

    local res = request({
        Url = url,
        Method = "GET",
        Headers = headers
    })

    if not res or res.StatusCode ~= 200 then
        error(`error while requiring: {url} {res and res.StatusCode}`)
    end

    local fn, errorMsg = loadstring(res.Body, url)

    if not fn then
        error(`error on loadstring: {url} {errorMsg}`)
    end

    return fn()
end

return Module
