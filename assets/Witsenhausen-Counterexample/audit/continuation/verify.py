from pathlib import Path
import os, subprocess, tempfile
def run():
    base=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as t:
        for name in ('main','local','far'):
            exe=str(Path(t)/name)
            subprocess.run(['g++','-O3','-std=c++17','-ffp-contract=off','-fopenmp',str(base/(name+'.cpp')),'-o',exe],check=True)
            subprocess.run([exe],env=dict(os.environ,OMP_NUM_THREADS='2'),check=True)
if __name__=='__main__':run()
