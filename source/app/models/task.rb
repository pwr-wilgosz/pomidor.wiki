class Task < ActiveRecord::Base
  belongs_to :list

  include WithIdentifier

  PRIORITIES = (1..4).to_a
end
