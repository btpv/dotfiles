local mx_master_names = {
    "mx-master-3s-mouse",
    "logitech-mx-master-3s",
    "logiops-virtual-input"
}
local mx_master_config = {
    sensitivity = -0.75,
    -- scroll_factor = 0.1,
}
mx_master = {}
local function merge(t1, t2)
    local result = {}
    for k, v in pairs(t1) do result[k] = v end
    for k, v in pairs(t2) do result[k] = v end
    return result
end

for _, name in ipairs(mx_master_names) do
    hl.device(merge(mx_master_config, { name = name }))
end

hl.config({
    input = {
        emulate_discrete_scroll = 1
    }
})