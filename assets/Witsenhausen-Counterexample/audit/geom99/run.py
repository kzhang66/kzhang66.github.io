"""Run in any directory. Requires g++ with IEEE binary64 and GNU C++17."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent

def run():
    with TemporaryDirectory() as tmp:
        for f in ("constants", "packets", "travel", "dual", "local", "far", "replay/main"):
            exe = str(Path(tmp) / Path(f).name)
            print("Checking", f, flush=True)
            subprocess.run(["g++", "-std=c++17", "-O3", "-fno-fast-math", "-ffp-contract=off",
                            str(HERE / (f+".cpp")), "-o", exe], check=True)
            subprocess.run([exe], check=True)
if __name__ == "__main__":
    run()
