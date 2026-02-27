module Forms exposing (main)

import Browser
import Html exposing (..)
import Html.Attributes exposing (..)
import Html.Events exposing (onInput)



-- Main


main : Program () Model Msg
main =
    Browser.sandbox { init = init, update = update, view = view }



-- MODEL


type alias Model =
    { name : String
    , password : String
    , passwordAgain : String
    }


init : Model
init =
    Model "" "" ""



-- UPDATE


type Msg
    = Name String
    | Password String
    | PasswordAgain String


update : Msg -> Model -> Model
update msg model =
    case msg of
        Name name ->
            { model | name = name }

        Password password ->
            { model | password = password }

        PasswordAgain passwordAgain ->
            { model | passwordAgain = passwordAgain }



-- VIEW


view : Model -> Html Msg
view model =
    div []
        [ viewInput "text" "Name" model.name Name
        , viewInput "password" "Password" model.password Password
        , viewInput "password" "Re-enter Password" model.passwordAgain PasswordAgain
        , viewValidation model
        ]


viewInput : String -> String -> String -> (String -> msg) -> Html msg
viewInput t p v toMsg =
    input [ type_ t, placeholder p, value v, onInput toMsg ] []


validators : List (String -> Bool)
validators =
    [ String.any Char.isUpper
    , String.any Char.isLower
    , String.any Char.isDigit
    ]


passwordIsSecure : String -> Bool
passwordIsSecure password =
    List.all (\validate -> validate password) validators


viewValidation : Model -> Html Msg
viewValidation model =
    if String.length model.password < 8 then
        div [ style "color" "red" ] [ text "Password should be at least 8 character long." ]

    else if model.password == model.passwordAgain then
        if not (passwordIsSecure model.password) then
            div [ style "color" "red" ] [ text "Password should contain upper case, lower case, and numeric characters." ]

        else
            div [ style "color" "green" ] [ text "OK" ]

    else
        div [ style "color" "red" ] [ text "Passwords do not match!" ]
