# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Runnable;
my $jci_RunnableInterface;

role org::allbinary::thread::RunnableInterface does java::lang::Runnable {
}

class org::allbinary::thread::RunnableInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_RunnableInterface;
        $jci_RunnableInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::thread::RunnableInterface', org::allbinary::thread::RunnableInterface);
JR.register('org::allbinary::thread::RunnableInterface_jstatics', org::allbinary::thread::RunnableInterface_jstatics);
#jdeclare: isRunning_0 setRunning_1 setThread_1

