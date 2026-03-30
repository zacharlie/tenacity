function tenacity(task)
    local ok, result = pcall(task)
    if ok then
        return result
    else
        return tenacity(task)
    end
end
