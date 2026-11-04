function elm-derive --wraps='elm-review --fix --template gampleman/elm-review-derive/preview' --description 'alias elm-derive elm-review --fix --template gampleman/elm-review-derive/preview'
    elm-review --fix --template gampleman/elm-review-derive/preview $argv
end
