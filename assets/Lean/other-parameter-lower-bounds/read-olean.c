/* Linux x86-64. Opt out of hinted, read-only private file mappings.
   Lean 4.19.0 then reads those files via its ordinary stream fallback.
   This launcher only adds a restriction to its own child process.
   It does not load, rewrite or interpret Lean proof data. */
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <errno.h>
#include <sys/mman.h>
#include <sys/prctl.h>
#include <sys/syscall.h>
#include <linux/filter.h>
#include <linux/seccomp.h>
#include <unistd.h>
#ifndef __x86_64__
#error This launcher requires x86-64 Linux
#endif
#define READ_ARG(i) BPF_STMT(BPF_LD|BPF_W|BPF_ABS,offsetof(struct seccomp_data,args[i]))
int main(int argc,char **argv) {
    if(argc<2)return 2;
    struct sock_filter rules[]={
      BPF_STMT(BPF_LD|BPF_W|BPF_ABS,offsetof(struct seccomp_data,nr)),
      BPF_JUMP(BPF_JMP|BPF_JEQ|BPF_K,__NR_mmap,0,7),
      READ_ARG(2),
      BPF_JUMP(BPF_JMP|BPF_JEQ|BPF_K,PROT_READ,0,5),
      READ_ARG(3),
      BPF_JUMP(BPF_JMP|BPF_JEQ|BPF_K,MAP_PRIVATE,0,3),
      BPF_STMT(BPF_LD|BPF_W|BPF_ABS,offsetof(struct seccomp_data,args[0])+4),
      BPF_JUMP(BPF_JMP|BPF_JEQ|BPF_K,0,1,0),
      BPF_STMT(BPF_RET|BPF_K,SECCOMP_RET_ERRNO|ENOMEM),
      BPF_STMT(BPF_RET|BPF_K,SECCOMP_RET_ALLOW)
    };
    struct sock_fprog policy={sizeof(rules)/sizeof(*rules),rules};
    if(prctl(PR_SET_NO_NEW_PRIVS,1,0,0,0) || prctl(PR_SET_SECCOMP,SECCOMP_MODE_FILTER,&policy)){
        perror("per-process file-mapping restriction");return 3;
    }
    execvp(argv[1],argv+1);
    perror("execvp");return 4;
}
