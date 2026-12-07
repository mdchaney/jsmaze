#!/usr/bin/env ruby

# Unicode x2571 and x2572 are slashes

while true
  print (rand < 0.5 ? "\u2571" : "\u2572")
end
