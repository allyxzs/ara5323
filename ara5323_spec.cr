require "spec"
require "../src/ara5323"

describe Ara5323 do
  it "identifies itself in three languages" do
    Ara5323.summary("en").should contain("ARA 5323")
    Ara5323.summary("pt").should contain("ARA 5323")
    Ara5323.summary("es").should contain("ARA 5323")
  end

  it "has ideas in EN, PT and ES" do
    Ara5323::IDEAS.size.should eq(4)
    Ara5323::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5323.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5323::Task.new("a", true), Ara5323::Task.new("b")]
    Ara5323.tasks_done(tasks).should eq(1)
    guests = [Ara5323::Guest.new("Ana", 1, true), Ara5323::Guest.new("Bob", 2)]
    Ara5323.confirmed_count(guests).should eq(1)
    Ara5323.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5323.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5323::Moment.new("20:00", "toast"), Ara5323::Moment.new("19:00", "arrival")]
    Ara5323.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5323.search_ideas("", "en").size.should eq(4)
    Ara5323.privacy_note("en").should contain("device")
    Ara5323.privacy_note("pt").should contain("aparelho")
    Ara5323.privacy_note("es").should contain("dispositivo")
  end
end
