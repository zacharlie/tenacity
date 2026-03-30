def tenacity(task)
  task.call
rescue => e
  tenacity(task)
end
