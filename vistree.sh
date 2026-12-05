#!/bin/bash

rec_nav () {

    local Path=$1;
    local Children=$(ls $Path);
    local NChildren=$(ls $Path | wc -l);

    local LeadingSpace=$2;
    local NestingSpace="";

    local Nesting=$3;
    local Size=$((($NChildren+1)**$Nesting));

    if (($Size > 100)); then
        echo "$LeadingSpace└── ... [$NChildren]";
    else
        local count=0;
        for Child in $Children; do
            ((count++));

            local Arrow="";
            if ((count==NChildren)); then
                NestingSpace="    ";
                Arrow="└── ";
            else
                NestingSpace="│   ";
                Arrow="├── ";
            fi

            echo "$LeadingSpace$Arrow$Child";

            ChildPath=$Path/$Child;
            if [ -d "$ChildPath" ]; then
                rec_nav $ChildPath "$LeadingSpace$NestingSpace" $(($Nesting+1));
            fi
        done
    fi
}

rec_nav $(pwd) "" 1
