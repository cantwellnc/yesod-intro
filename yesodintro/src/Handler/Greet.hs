{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TemplateHaskell #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE QuasiQuotes #-}

module Handler.Greet where

import Import
{-
getGreetR :: Text -> Handler Html
getGreetR name = 
    defaultLayout $ do 
        setTitle "Hello, there!"
        [whamlet|<p> Hello there #{name}!|]

-} 
-- ex with JSON instead of HTML
-- so you could just use this as a backend without serving HTML directly
-- if ya like. FE will still render this for you which is kinda cool 
-- uses aeson.Value (JSON) + this builds json vals using combinators
-- getGreetR :: Text -> Handler Value 
-- getGreetR name = pure $ object ["name" .= name]

-- you can also provide multiple reps by changing
-- request headers (Accept: content-type/json)
getGreetR :: Text -> Handler TypedContent 
getGreetR name = selectRep $ do 
    provideRep $ pure $ object ["name" .= name]
    provideRep $ defaultLayout $ do 
        setTitle "Hello, there!"
        [whamlet|<p> Hello there #{name}!|]
