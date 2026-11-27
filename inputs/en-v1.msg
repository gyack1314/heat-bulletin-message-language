message risk(fact heat) {
  select heat.status {
    exact => number(heat.value) " degrees for the morning";
    missing => "Temperature unavailable";
  }
}
message morning(fact heat) { call risk(heat); }
message evening(fact night) { call risk(night); }
