#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=worldcup --no-align --tuples-only -c"

# Total number of goals in all games from winning teams
echo -e "\nTotal number of goals in all games from winning teams:"
$PSQL "SELECT SUM(winner_goals) FROM games;"

# Total number of goals in all games from both teams combined
echo -e "\nTotal number of goals in all games from both teams combined:"
$PSQL "SELECT SUM(winner_goals + opponent_goals) FROM games;"

# Average number of goals in all games from the winning teams
echo -e "\nAverage number of goals in all games from the winning teams:"
$PSQL "SELECT AVG(winner_goals) FROM games;"

# Average number of goals in all games from the winning teams rounded to two decimal places
echo -e "\nAverage number of goals in all games from the winning teams rounded to two decimal places:"
$PSQL "SELECT ROUND(AVG(winner_goals), 2) FROM games;"

# Average number of goals in all games from both teams
echo -e "\nAverage number of goals in all games from both teams:"
$PSQL "SELECT AVG(winner_goals + opponent_goals) FROM games;"

# Most goals scored in a single game by one team
echo -e "\nMost goals scored in a single game by one team:"
$PSQL "SELECT MAX(winner_goals) FROM games;"

# Number of games where the winning team scored more than two goals
echo -e "\nNumber of games where the winning team scored more than two goals:"
$PSQL "SELECT COUNT(*) FROM games WHERE winner_goals > 2;"

# Winner of the 2018 tournament team name
echo -e "\nWinner of the 2018 tournament team name:"
$PSQL "SELECT name FROM teams JOIN games ON teams.team_id = games.winner_id WHERE year = 2018 AND round = 'Final';"

# List of teams who played in the 2014 'Eighth-Final' round
echo -e "\nList of teams who played in the 2014 'Eighth-Final' round:"
$PSQL "SELECT DISTINCT name FROM teams JOIN games ON teams.team_id IN (games.winner_id, games.opponent_id) WHERE year = 2014 AND round = 'Eighth-Final' ORDER BY name;"

# List of unique winning team names in the whole data set
echo -e "\nList of unique winning team names in the whole data set:"
$PSQL "SELECT DISTINCT name FROM teams JOIN games ON teams.team_id = games.winner_id ORDER BY name;"

# Year and team name of all the champions
echo -e "\nYear and team name of all the champions:"
$PSQL "SELECT year, name FROM games JOIN teams ON games.winner_id = teams.team_id WHERE round = 'Final' ORDER BY year;"

# List of teams that start with 'Co'
echo -e "\nList of teams that start with 'Co':"
$PSQL "SELECT name FROM teams WHERE name LIKE 'Co%' ORDER BY name;"
