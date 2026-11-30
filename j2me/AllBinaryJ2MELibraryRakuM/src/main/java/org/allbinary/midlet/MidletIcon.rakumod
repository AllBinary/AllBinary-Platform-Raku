# Generated Code Do Not Modify
# package org.allbinary.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_MidletIcon;
my $jsf_MidletIcon__RESOURCE = 'icon';

class org::allbinary::midlet::MidletIcon is java::lang::Object {

    submethod TWEAK() { $jci_MidletIcon or org::allbinary::midlet::MidletIcon.jclinit; }

    method jclinit() {
        return if $jci_MidletIcon;
        $jci_MidletIcon = True;
    }
    method jsget_RESOURCE() is rw { $jci_MidletIcon or org::allbinary::midlet::MidletIcon.jclinit; $jsf_MidletIcon__RESOURCE }

    method initFields_MidletIcon() {
        self;
    }

    method jinit_MidletIcon_0() {
        self.jinit_Object_0();
        self.initFields_MidletIcon();
        self;
    }
}


JR.register('org::allbinary::midlet::MidletIcon', org::allbinary::midlet::MidletIcon);

