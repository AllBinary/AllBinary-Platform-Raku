# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_MidletStrings;
my $jsf_MidletStrings__instance = Any;

class org::allbinary::midlet::MidletStrings is java::lang::Object {
    has $.jf_COMMAND_ACTION is rw = Any;

    submethod TWEAK() { $jci_MidletStrings or org::allbinary::midlet::MidletStrings.jclinit; }

    method jclinit() {
        return if $jci_MidletStrings;
        $jci_MidletStrings = True;
        $jsf_MidletStrings__instance = JR.c('org::allbinary::midlet::MidletStrings').new.jinit_MidletStrings_0();
    }
    method jsget_instance() is rw { $jci_MidletStrings or org::allbinary::midlet::MidletStrings.jclinit; $jsf_MidletStrings__instance }

    method initFields_MidletStrings() {
        $!jf_COMMAND_ACTION = 'commandAction';
        self;
    }

    method jinit_MidletStrings_0() {
        self.jinit_Object_0();
        self.initFields_MidletStrings();
        self;
    }
    method getInstance_0() {
        $jci_MidletStrings or org::allbinary::midlet::MidletStrings.jclinit;
        return $jsf_MidletStrings__instance;
    }
}


JR.register('org::allbinary::midlet::MidletStrings', org::allbinary::midlet::MidletStrings);

