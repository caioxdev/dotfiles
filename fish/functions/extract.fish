function extract --description 'extrai qualquer arquivo'
    for f in $argv
        switch $f
            case '*.tar.gz' '*.tgz'
                tar xzf $f
            case '*.tar.xz'
                tar xJf $f
            case '*.tar.bz2'
                tar xjf $f
            case '*.tar'
                tar xf $f
            case '*.zip'
                unzip $f
            case '*'
                echo "formato desconhecido: $f"
        end
    end
end
