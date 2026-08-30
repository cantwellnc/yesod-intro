module ThingLeague.Core where

import Import
import Data.UUID

newtype LeagueId = LeagueId UUID
newtype UserId = UserId UUID
newtype RoundId = RoundId UUID
newtype SubmissionId = SubmissionId UUID

data LeagueState = Open | InProgress | Complete deriving (Eq, Show)
data RoundState = Open | Voting | Complete deriving (Eq, Show)

data Round = Round 
    {   roundId :: RoundId
    ,   roundLeague :: LeagueId 
    ,   roundTheme :: Text
    ,   roundState :: RoundState 
    ,   roundSubmitDeadline :: UTCTime 
    ,   roundBudget :: Int 
    ,   roundMaxPerSubmission :: Int 
    }

{-
What functionality do we need? 
- CRUD user

- CRUD league
- join league as user
- create invite for league
- league transitions
- results for league 

- Round transitions
- create playlist of media for Round
- save vote(s) for Round
- submit vote(s) for Round
- results for Round
-}