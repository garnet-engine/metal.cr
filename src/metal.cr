{% unless flag?(:darwin) %}
  {% raise "metal currently supports macOS only" %}
{% end %}
require "./lib_metal"
require "./metal/enums"
require "./metal/api"
require "./metal/generated"
require "./metal/convenience"
