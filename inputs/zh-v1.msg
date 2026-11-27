message risk(fact heat) {
  select heat.status {
    exact => "气温" number(heat.value) "度";
    missing => "气温暂缺";
  }
}
message morning(fact heat) { "今晨" call risk(heat); }
message evening(fact night) { call risk(night); }
