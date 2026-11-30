# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_PriorityRunnable;

role org::allbinary::thread::PriorityRunnable does java::lang::Runnable {
}

class org::allbinary::thread::PriorityRunnable_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_PriorityRunnable;
        $jci_PriorityRunnable = True;
    }
    
    
    
}


JR.register('org::allbinary::thread::PriorityRunnable', org::allbinary::thread::PriorityRunnable);
JR.register('org::allbinary::thread::PriorityRunnable_jstatics', org::allbinary::thread::PriorityRunnable_jstatics);
#jdeclare: getPriority_0 isDone_0 reset_0

