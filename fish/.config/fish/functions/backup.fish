function backup --argument-names filename --description "Copy a file to <file>.bak"
    cp -- "$filename" "$filename.bak"
end
