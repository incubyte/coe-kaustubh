# frozen_string_literal: true

# Reading an unfamiliar method (Day 3)
# ------------------------------------------------------------------
# Source gem:  activesupport (Rails) — MIT licensed
# File:        lib/active_support/core_ext/object/blank.rb
# Method:      Object#blank?
# Link:        https://github.com/rails/rails/blob/main/activesupport/lib/active_support/core_ext/object/blank.rb
#
# The actual method, as defined in ActiveSupport:
#
#   class Object
#     def blank?
#       respond_to?(:empty?) ? !!empty? : !self
#     end
#   end
#
# STEP 1 — Plain-words reading (before running):
#   - If the object responds to #empty? (String, Array, Hash, ...), it is blank
#     when empty? is true. The leading !! coerces that into a real true/false.
#   - Otherwise (numbers, true, custom objects), it is blank only when the object
#     itself is falsey (nil or false), via !self.
#   So I expect "", [], {}, nil, false to be blank; "x", [1], 0, 5 to be present.
# ------------------------------------------------------------------

# STEP 2 — Runnable copy of the same definition, to check the reading:
class Object
  def blank?
    respond_to?(:empty?) ? !!empty? : !self
  end
end

# STEP 3 — Run it:  ruby code/reading/unfamiliar_method.rb
examples = ["", "x", "  ", [], [1], {}, { a: 1 }, nil, false, true, 0, 5]
examples.each { |obj| printf("%-8s blank? => %s\n", obj.inspect, obj.blank?) }

# ------------------------------------------------------------------
# STEP 4 — What I got right / wrong after running:
#   - Right: "", [], {}, nil, false are blank; "x", [1], 0, 5 are not.
#   - Surprised me: "  " (spaces) is NOT blank here, because " ".empty? is false.
#     ActiveSupport makes whitespace-only strings blank via a SEPARATE
#     String#blank? override (a regex), not this Object#blank?.
#   - 0 is NOT blank: 0 is truthy in Ruby, so !self is false.
