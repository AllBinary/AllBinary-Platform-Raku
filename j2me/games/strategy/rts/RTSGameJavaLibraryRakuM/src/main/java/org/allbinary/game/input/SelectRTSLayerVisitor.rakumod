# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_SelectRTSLayerVisitor;

class org::allbinary::game::input::SelectRTSLayerVisitor is org::allbinary::logic::util::visitor::Visitor {

    submethod TWEAK() { $jci_SelectRTSLayerVisitor or org::allbinary::game::input::SelectRTSLayerVisitor.jclinit; }

    method jclinit() {
        return if $jci_SelectRTSLayerVisitor;
        $jci_SelectRTSLayerVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_SelectRTSLayerVisitor() {
        self;
    }
    method jinit_SelectRTSLayerVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_SelectRTSLayerVisitor();
        self;
    }
}


JR.register('org::allbinary::game::input::SelectRTSLayerVisitor', org::allbinary::game::input::SelectRTSLayerVisitor);

