# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::PCGameInputMapping;
my $jci_DesktopGameInputMapping;

class org::allbinary::game::input::DesktopGameInputMapping is org::allbinary::game::input::PCGameInputMapping {

    submethod TWEAK() { $jci_DesktopGameInputMapping or org::allbinary::game::input::DesktopGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_DesktopGameInputMapping;
        $jci_DesktopGameInputMapping = True;
        org::allbinary::game::input::PCGameInputMapping.jclinit;
    }

    method initFields_DesktopGameInputMapping() {
        self;
    }

    method jinit_DesktopGameInputMapping_0() {
        self.jinit_PCGameInputMapping_0();
        self.initFields_DesktopGameInputMapping();
        self;
    }
    method getDefault_0() {
        return JR.c('org::allbinary::game::input::DesktopDefaultGameInputMapping').new.jinit_DesktopDefaultGameInputMapping_0().getInputMapping_0();
    }
}


JR.register('org::allbinary::game::input::DesktopGameInputMapping', org::allbinary::game::input::DesktopGameInputMapping);

