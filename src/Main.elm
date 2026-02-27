module Main exposing (Model, Msg(..), init, main, update, view)

import Browser
import Html exposing (Html, button, div, text)
import Html.Events exposing (onClick)



-- MAIN


main : Program () Model Msg
main =
    Browser.sandbox { init = init, update = update, view = view }



-- MODEL


type alias Model =
    Int


init : Model
init =
    0



-- UPDATE


type Msg
    = Increment
    | Decrement
    | Reset
    | Increment10
    | Decrement10


update : Msg -> Model -> Model
update msg model =
    case msg of
        Increment ->
            model + 1

        Decrement ->
            model - 1

        Reset ->
            0

        Increment10 ->
            model + 10

        Decrement10 ->
            model - 10



-- VIEW


view : Model -> Html Msg



-- Here, it looks like we're layering elements.
-- We have a `div` which contains 2 buttons and a display.
-- Clicking on each one appropriately updates the model.


view model =
    div []
        [ button [ onClick Increment ] [ text "+" ]
        , button [ onClick Increment10 ] [ text "+ 10" ]
        , div [] [ text (String.fromInt model) ]
        , button [ onClick Decrement ] [ text "-" ]
        , button [ onClick Decrement10 ] [ text "- 10" ]
        , button [ onClick Reset ] [ text "Reset" ]
        ]
