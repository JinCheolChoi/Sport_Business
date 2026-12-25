include_options <- list(
  
  livescores = c(
    "sport", "round", "stage", "group",
    "aggregate", "league", "season", "coaches",
    "tvStations", "venue", "state", "weatherReport",
    "lineups", "events", "timeline", "comments",
    # "trends",
    "statistics", "periods", "participants",
    # "odds",
    # "premiumOdds",
    # "inplayOdds",
    # "prematchNews",
    # "postmatchNews",
    "metadata",
    "sidelined",
    # "predictions",
    "referees",
    "formations",
    # "ballCoordinates",
    "scores"
    # "xGFixture",
    # "expectedLineups"
  ),
  
  fixtures = c(
    "sport", "round", "stage", "group",
    "aggregate", "league", "season", "coaches",
    "tvStations", "venue", "state", "weatherReport",
    "lineups", "events", "timeline", "comments",
    # "trends",
    "statistics", "periods", "currentPeriod",
    "participants", "odds",
    # "premiumOdds",
    # "inplayOdds",
    # "prematchNews",
    # "postmatchNews",
    "metadata", "sidelined",
    # "predictions",
    "referees", "formations",
    # "ballCoordinates",
    "scores"
    # "xGFixture",
    # "pressure",
    # "expectedLineups",
    # "matchfacts"
  ),
  
  teams = c(
    "sport", "country", "venue", "coaches",
    "rivals", "players", "latest", "upcoming",
    "seasons", "activeSeasons", "sidelined",
    "sidelinedHistory", "statistics", "trophies",
    "socials", "rankings"
  ),
  
  players = c(
    "sport", "country", "city", "nationality",
    "transfers", "pendingTransfers", "teams",
    "statistics", "latest", "position",
    "detailedPosition", "lineups", "trophies",
    "metadata"
  ),
  
  leagues = c(
    "sport", "country", "stages", "currentSeason",
    "seasons", "latest", "upcoming", "inplay",
    "today"
  ),
  
  seasons = c(
    "sport", "league", "teams", "stages",
    "currentStage", "fixtures", "groups",
    "statistics", "topscorers"
  ),
  
  stages = c(
    "league", "season", "type", "sport",
    "rounds", "currentRound", "groups",
    "fixtures", "aggregates", "topscorers",
    "statistics"
  ),
  
  rounds = c(
    "sport", "league", "season", "stage",
    "fixtures", "statistics"
  ),
  
  standings = c(
    "participant", "season", "league", "stage",
    "group", "round", "rule", "details",
    "form", "sport"
  ),
  
  coaches = c(
    "sport", "country", "teams", "statistics",
    "nationality", "trophies", "player", "fixtures"
  ),
  
  referees = c(
    "sport", "country", "statistics",
    "nationality", "city"
  ),
  
  venues = c(
    "country", "city", "fixtures"
  ),
  
  squads_current = c(
    "team", "player", "position",
    "detailedPosition", "transfer"
  ),
  
  squads_historical = c(
    "player", "team", "season",
    "details", "position"
  ),
  
  topscorers_by_stage = c(
    "season", "stage", "player",
    "participant", "type"
  ),
  
  transfers = c(
    "sport", "player", "type", "fromTeam",
    "toTeam", "position", "detailedPosition"
  ),
  
  transfer_rumours = c(
    "sport", "player", "type", "fromTeam",
    "toTeam", "position", "detailedPosition"
  ),
  
  predictions = c(
    "type", "fixture"
  ),
  
  match_facts = c(
    "type", "sport", "fixture"
  ),
  
  expected_by_player = c(
    "type", "fixture", "player", "team"
  ),
  
  prematch_odds_by_fixture = c(
    "fixture", "market", "bookmaker"
  ),
  
  rivals = c(
    "team", "rival"
  ),
  
  commentaries = c(
    "fixture", "player", "relatedPlayer"
  ),
  
  schedules = character(0)
  
)