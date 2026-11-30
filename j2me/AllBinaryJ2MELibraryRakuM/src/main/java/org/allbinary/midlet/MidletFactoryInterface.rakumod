# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_MidletFactoryInterface;

class org::allbinary::midlet::MidletFactoryInterface is java::lang::Object {

    submethod TWEAK() { $jci_MidletFactoryInterface or org::allbinary::midlet::MidletFactoryInterface.jclinit; }

    method jclinit() {
        return if $jci_MidletFactoryInterface;
        $jci_MidletFactoryInterface = True;
    }

    method initFields_MidletFactoryInterface() {
        self;
    }

    method jinit_MidletFactoryInterface_0() {
        self.jinit_Object_0();
        self.initFields_MidletFactoryInterface();
        self;
    }
    method getInstance_0() {
        return JR.c('org::allbinary::midlet::AllBinaryMidlet').getNullInstance_0();
    }
}


JR.register('org::allbinary::midlet::MidletFactoryInterface', org::allbinary::midlet::MidletFactoryInterface);

