# The full confirmed semantic map at one publish tick. header.stamp = snapshot
# time; header.frame_id = "map" (all target poses are in the `map` frame).
std_msgs/Header header
SemanticTarget[] targets
