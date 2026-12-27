function R = Rrpy(roll, pitch, yaw)
    R = Rx(roll)*Ry(pitch)*Rz(yaw);
end