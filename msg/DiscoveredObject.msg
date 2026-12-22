# One object found by label-free discovery (dome_semantic F39), in the SLAM
# `map` frame. Every object is sent, whatever its status, with its counts, so
# a reader can show each kind on its own. Published by dome_semantic's
# discovery_node.

uint8 schema_version              # bump on any breaking field change; readers gate on it

# status: what the object is taken to be now. Checked in this order, so an
# object ruled out by the map is WALL or UNKNOWN even if it was promoted.
uint8 STATUS_CANDIDATE = 0        # sighted, not yet seen enough to promote
uint8 STATUS_PROMOTED = 1         # seen enough times from enough viewpoints
uint8 STATUS_DROPPED = 2          # its place was seen through more often than seen
uint8 STATUS_WALL = 3             # on a long piece of the lidar map
uint8 STATUS_UNKNOWN = 4          # its center lies where the lidar has never seen
uint8 status

uint32 object_id                  # stable for the run
geometry_msgs/Point center        # x, y of the center in `map`; z is 0
float32 size_m                    # largest dimension, median over its sightings
float32 height_m                  # height, median over its sightings
uint32 sighting_count             # sightings joined into it
uint32 viewpoint_count            # different places or directions it was seen from
uint32 hit_frames                 # depth frames that saw it
uint32 miss_frames                # depth frames that saw through its place
builtin_interfaces/Time first_seen
builtin_interfaces/Time last_seen
string name                       # a short noun from a model; empty until named
string description                # one sentence from the same model, or empty
