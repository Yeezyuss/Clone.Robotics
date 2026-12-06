"""Full assembly: arm -> wrist -> hand (5 fingers). Run: python hand_assembly.py"""
from arm import Arm
from wrist import Wrist
from fingers import Finger

FINGERS = ["thumb", "index", "middle", "ring", "pinky"]

class RobotHand:
    def __init__(self):
        self.arm = Arm()
        self.wrist = Wrist()
        self.fingers = {n: Finger(n) for n in FINGERS}

    def step(self, dt=0.01):
        self.arm.step(dt); self.wrist.step(dt)
        for f in self.fingers.values(): f.step(dt)

    def run(self, seconds=1.0, dt=0.01):
        for _ in range(int(seconds / dt)): self.step(dt)

    # ---- movements ----
    def open_hand(self):
        for f in self.fingers.values(): f.command(0.0)
    def fist(self):
        for f in self.fingers.values(): f.command(1.0)
    def pinch(self):
        for n, f in self.fingers.items(): f.command(0.7 if n in ("thumb", "index") else 0.0)
    def point(self):
        for n, f in self.fingers.items(): f.command(0.0 if n == "index" else 1.0)
    def wave(self, phase: float):
        self.wrist.command(deviation=phase)
    def reach(self):
        self.arm.command(shoulder_pitch=0.65, elbow=0.7)

    def report(self, title):
        print(f"\n== {title} ==")
        print("arm   :", self.arm.pose())
        print("wrist :", self.wrist.pose())
        for n, f in self.fingers.items(): print(f"{n:6}:", f.pose())

if __name__ == "__main__":
    h = RobotHand()
    h.wrist.command(); h.arm.command(**{k:0.5 for k in h.arm.joints}); h.open_hand(); h.run(1); h.report("open")
    h.fist(); h.run(1); h.report("fist")
    h.point(); h.run(1); h.report("point")
    h.reach(); h.wave(0.9); h.run(1); h.report("reach + wrist deviate")
