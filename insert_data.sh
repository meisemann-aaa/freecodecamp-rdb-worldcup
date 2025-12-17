#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

# clear DB
echo $($PSQL "TRUNCATE TABLE games, teams;")

# insert teams
cat games.csv | while IFS="," read YEAR ROUND WINNER OPPONENT WGOALS OGOALS
do
  if [[ $YEAR != "year" ]]
  then
    # check if winning team exists
    WTEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    # insert if not exists
    if [[ -z $WTEAM_ID ]]
    then
      echo $($PSQL "INSERT INTO teams (name) VALUES ('$WINNER')")
    fi
    WTEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$WINNER'")
    # check if opposing team exists
    OTEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    # insert if not exists
    if [[ -z $OTEAMID ]]
    then
      echo $($PSQL "INSERT INTO teams (name) VALUES ('$OPPONENT')")
    fi
    OTEAM_ID=$($PSQL "SELECT team_id FROM teams WHERE name='$OPPONENT'")
    if [[ $WTEAM_ID && $OTEAM_ID ]]
    then
      echo $($PSQL "INSERT INTO games (year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES ($YEAR, '$ROUND', $WTEAM_ID, $OTEAM_ID, $WGOALS, $OGOALS)")
    fi
  fi
done