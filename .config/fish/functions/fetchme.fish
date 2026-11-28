function fetchme --wraps='fastfetch --config examples/32.jsonc' --wraps='fastfetch --config examples/13.jsonc --logo none --logo-position top --disable-linewrap' --description 'alias fetchme=fastfetch --config examples/13.jsonc --logo none --logo-position top --disable-linewrap'
    fastfetch --config examples/13.jsonc --logo none --logo-position top --disable-linewrap $argv
end
