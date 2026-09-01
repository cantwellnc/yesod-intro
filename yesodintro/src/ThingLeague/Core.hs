module ThingLeague.Core where

import Import
import Data.UUID

newtype LeagueId = LeagueId UUID
newtype UserId = UserId UUID
newtype RoundId = RoundId UUID
newtype SubmissionId = SubmissionId UUID
newtype VoteId = VoteId UUID
newtype MemberId = MemberId UUID UUID -- league + user


data LeagueState = LeagueOpen | LeagueInProgress | LeagueComplete deriving (Eq, Show)
data RoundState = Open | Voting | Complete deriving (Eq, Show)

newtype Round = Round {   
    roundId               :: RoundId,
    roundLeague           :: LeagueId,
    roundTheme            :: Text,
    roundState            :: RoundState,
    roundSubmitDeadline   :: UTCTime,
    roundBudget           :: Int,
    roundMaxPerSubmission :: Int
}

newtype User = User {
    id          :: UserId, 
    displayName :: Text, 
    email       :: Text, 
    createdAt   :: UTCTime
}

newtype LeagueMember = LeagueMember {
    leagueId :: LeagueId, 
    userId   :: UserId, 
    joinedAt :: UTCTime
}

newtype Submission = Submission {
    id          :: SubmissionId, 
    url         :: Text, 
    comment     :: Text, 
    submittedAt :: UTCTime
}

newtype Vote = Vote {
    id      :: VoteId, 
    roundId :: RoundId,
    voterId :: UserId, 
    points  :: Int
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

{-
example PG schema

users(id uuid pk, display_name text, email text unique, created_at timestamptz)

leagues(id uuid pk, name text, created_by uuid references users, created_at timestamptz)

league_members(league_id references leagues, user_id references users,
                joined_at timestamptz, primary key (league_id, user_id))

rounds(id uuid pk, league_id references leagues, theme text,
       state text check (state in ('open','voting','complete')),
       submission_deadline timestamptz, voting_deadline timestamptz,
       budget int not null default 10,
       max_per_submission int not null default 5,
       created_at timestamptz)

submissions(id uuid pk, round_id references rounds, member_id references users,
            url text not null, comment text, submitted_at timestamptz,
            unique (round_id, member_id))   -- one submission per member per round

votes(id uuid pk, round_id references rounds, voter_id references users,
      submission_id references submissions, points int not null check (points > 0),
      unique (round_id, voter_id, submission_id))
-}

createUser :: (Monad m) => 
    String -> -- email
    String -> -- password
    m UserId -- some effect returning uid

-- USERS
getUser :: (Monad m) => UserId -> m User

updateUser :: (Monad m) => UserId -> User -> m UserId

deleteUser :: (Monad m) => UserId -> m ()

-- ROUNDS
createRound :: (Monad m) => Round -> m RoundId

getRound :: (Monad m) => RoundId -> m Round

updateRound :: (Monad m) => RoundId -> Round -> m RoundId

deleteRound :: (Monad m) => RoundId -> m ()

-- LEAGUES
createLeague :: (Monad m) => League -> m LeagueId

getLeague :: (Monad m) => LeagueId -> m League

updateLeague:: (Monad m) => LeagueId -> League -> m LeagueId

deleteLeague :: (Monad m) => LeagueId -> m ()

-- VOTES
createVote :: (Monad m) => Vote -> m VoteId

getVote :: (Monad m) => VoteId -> m Vote

updateVote :: (Monad m) => VoteId -> Vote -> m VoteId

deleteVote :: (Monad m) => VoteId -> m ()

-- SUBMISSIONS
createSubmission :: (Monad m) => Submission -> m SubmissionId

getSubmission :: (Monad m) => SubmissionId -> m Submission

updateSubmission :: (Monad m) => SubmissionId -> Submission -> m SubmissionId

deleteSubmission :: (Monad m) => SubmissionId -> m ()

{-
flow: 

create account if not exists
create league if not exists
generate link if not exists

register for league if not registered
 
-- league begins
-- round 1 begins
-- create submission if not exists 
    -- possibly update existing submission
-- submission ends, voting begins 
-- create votes if not exists 
    -- possibly update existing votes
-- 

-}

