# Generated Code Do Not Modify
# package org.allbinary.thread
use v6.d;
need JR;
need java::lang::Object;
my $jci_SynchObject;

class org::allbinary::thread::SynchObject is java::lang::Object {

    submethod TWEAK() { $jci_SynchObject or org::allbinary::thread::SynchObject.jclinit; }

    method jclinit() {
        return if $jci_SynchObject;
        $jci_SynchObject = True;
    }

    method initFields_SynchObject() {
        self;
    }

    method jinit_SynchObject_0() {
        self.jinit_Object_0();
        self.initFields_SynchObject();
        self;
    }
}


JR.register('org::allbinary::thread::SynchObject', org::allbinary::thread::SynchObject);

