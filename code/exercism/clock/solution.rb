# frozen_string_literal: true

class Clock
  MINUTES_PER_HOUR = 60
  HOURS_PER_DAY = 24
  MINUTES_PER_DAY = MINUTES_PER_HOUR * HOURS_PER_DAY

  def initialize(hour: 0, minute: 0)
    @total_minutes = ((hour * MINUTES_PER_HOUR) + minute) % MINUTES_PER_DAY
  end

  def to_s
    hours, minutes = @total_minutes.divmod(MINUTES_PER_HOUR)
    format("%02d:%02d", hours, minutes)
  end

  def +(other)
    Clock.new(minute: @total_minutes + other.total_minutes)
  end

  def -(other)
    Clock.new(minute: @total_minutes - other.total_minutes)
  end

  def ==(other)
    other.is_a?(Clock) && @total_minutes == other.total_minutes
  end

  protected

  attr_reader :total_minutes
end
