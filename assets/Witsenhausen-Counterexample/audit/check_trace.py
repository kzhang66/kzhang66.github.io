"""Check the domain of the weights in Lemma E.14. The optional entry test replays the two affected entry programs."""
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import hashlib
import os
import subprocess

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--entry", action="store_true", help="replay the first entry comparison and the interval test on the remaining cells")
    args = parser.parse_args()
    root = Path(__file__).resolve().parent
    incoming = root/"geom98"
    outgoing = root/"geom99"/"replay"
    cores = [d/"core.hpp" for d in (incoming, outgoing, root/"continuation")]
    if len({p.read_bytes() for p in cores}) != 1:
        raise ValueError("Trial weight implementations differ")
    left = (incoming/"guard.hpp").read_text()
    right = (outgoing/"guard.hpp").read_text().replace('"../interval.hpp"', '"interval.hpp"')
    if left != right or "double p=ee(.025*j)" not in right or "j=-400;j<=44" not in right:
        raise ValueError("Review the trial grid in the two interval programs")
    print("The three weight routines agree. Both interval tests use the same grid.", flush=True)
    flags = ["g++", "-O3", "-std=c++17", "-fno-fast-math", "-ffp-contract=off"]
    with TemporaryDirectory() as tmp:
        w = Path(tmp)
        def run(cmd):
            subprocess.run(cmd, cwd=w, env={**os.environ, "OMP_NUM_THREADS":"2"}, check=True)
        src = w/"weights.cpp"
        src.write_text(r'''
#include "core.hpp"
int main(){
    double smallest=4.0, largest=0.0;
    int count=0;
    for(int j=-400;j<=44;++j){
        const double p=ee(.025*j);
        if(!(p>0. && p<3.01))return 1;
        smallest=std::min(smallest,p);
        largest=std::max(largest,p);
        ++count;
    }
    std::printf("%d weights checked. Computed minimum %.17g and maximum %.17g.\n", count,smallest,largest);
    return count==445 ? 0:1;
}
''')
        run(flags+["-I",outgoing,src,"-o",w/"weights"])
        run([w/"weights"])
        if args.entry:
            for name in ("enter","hard"):
                run(flags+["-fopenmp",incoming/(name+".cpp"),"-o",w/name])
                run([w/name])
                if name=="enter":
                    b=(w/"hard.tsv").read_bytes()
                    sha=hashlib.sha256(b).hexdigest()
                    if len(b.splitlines())!=11963 or sha!="5e13e16824caa3592597e25986107439fbd29b3b715f0897acb05cdf277ec579":
                        raise ValueError("The remaining cells differ from the original calculation")
                    print("The 11,963 remaining cells match the archived digest.",flush=True)

if __name__=="__main__":
    main()
