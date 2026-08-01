# One confirmed object on the semantic map, in the SLAM `map` frame (F33 G1).
# Replaces the schemaless /targets/confirmed JSON: typed, versioned, carries yaw
# (via pose orientation) that the old JSON dropped. Owned/published by
# dome_semantic; consumed by the dome_mission go-to-target behavior (F35).

uint8 schema_version              # bump on any breaking field change; readers gate on it
string target_id                  # stable id across observations (WorldTracker track)
string label                      # object class, e.g. "can", "cup"
geometry_msgs/Pose pose           # position + yaw in the `map` frame
uint32 observation_count          # confirmed sightings folded into this target
builtin_interfaces/Time last_seen # stamp of the most recent confirming observation
string[] track_ids                # dome_vision detection track ids that merged in
