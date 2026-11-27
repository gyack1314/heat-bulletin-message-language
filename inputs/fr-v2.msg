message risk(fact heat) {
  select heat.status {
    exact => "Le relevé indique " number(heat.value) " degrés";
    range => "De " number(heat.min) " à " number(heat.max) " degrés";
    missing => "Température non disponible";
  }
}
message morning(fact heat) { call risk(heat); }
message evening(fact night) { call risk(night); }
