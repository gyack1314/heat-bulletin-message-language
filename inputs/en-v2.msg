message risk(fact heat) {
  select heat.status {
    exact => number(heat.value) " degrees for the morning";
    range => "Between " number(heat.min) " and " number(heat.max) " degrees";
    missing => "Temperature unavailable";
  }
}
message morning(fact heat) { call risk(heat); }
message evening(fact night, fact heat) { call risk(heat); }
