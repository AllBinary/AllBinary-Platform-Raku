# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_Anchor;
my $jsf_Anchor__TOP_LEFT = 0;

class org::allbinary::graphics::Anchor is java::lang::Object {

    submethod TWEAK() { $jci_Anchor or org::allbinary::graphics::Anchor.jclinit; }

    method jclinit() {
        return if $jci_Anchor;
        $jci_Anchor = True;
        $jsf_Anchor__TOP_LEFT = (JR.c('javax::microedition::lcdui::Graphics').jsget_TOP +& JR.c('javax::microedition::lcdui::Graphics').jsget_LEFT);
    }
    method jsget_TOP_LEFT() is rw { $jci_Anchor or org::allbinary::graphics::Anchor.jclinit; $jsf_Anchor__TOP_LEFT }

    method initFields_Anchor() {
        self;
    }

    method jinit_Anchor_0() {
        self.jinit_Object_0();
        self.initFields_Anchor();
        self;
    }
}


JR.register('org::allbinary::graphics::Anchor', org::allbinary::graphics::Anchor);

