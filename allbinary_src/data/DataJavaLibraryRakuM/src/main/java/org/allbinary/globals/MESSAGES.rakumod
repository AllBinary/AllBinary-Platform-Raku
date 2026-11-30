# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_MESSAGES;
my $jsf_MESSAGES__CONTACTADMIN = 'Please contact the administrator.';

class org::allbinary::globals::MESSAGES is java::lang::Object {

    submethod TWEAK() { $jci_MESSAGES or org::allbinary::globals::MESSAGES.jclinit; }

    method jclinit() {
        return if $jci_MESSAGES;
        $jci_MESSAGES = True;
    }
    method jsget_CONTACTADMIN() is rw { $jci_MESSAGES or org::allbinary::globals::MESSAGES.jclinit; $jsf_MESSAGES__CONTACTADMIN }

    method initFields_MESSAGES() {
        self;
    }
    method jinit_MESSAGES_0() {
        self.jinit_Object_0();
        self.initFields_MESSAGES();
        self;
    }
}


JR.register('org::allbinary::globals::MESSAGES', org::allbinary::globals::MESSAGES);

