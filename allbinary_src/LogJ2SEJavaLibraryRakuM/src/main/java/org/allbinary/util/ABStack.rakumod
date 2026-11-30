# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
need java::util::Stack;
my $jci_ABStack;

class org::allbinary::util::ABStack is java::util::Stack {

    submethod TWEAK() { $jci_ABStack or org::allbinary::util::ABStack.jclinit; }

    method jclinit() {
        return if $jci_ABStack;
        $jci_ABStack = True;
        java::util::Stack.jclinit;
    }

    method initFields_ABStack() {
        self;
    }

    method jinit_ABStack_0() {
        self.jinit_Stack_0();
        self.initFields_ABStack();
        self;
    }
}


JR.register('org::allbinary::util::ABStack', org::allbinary::util::ABStack);

