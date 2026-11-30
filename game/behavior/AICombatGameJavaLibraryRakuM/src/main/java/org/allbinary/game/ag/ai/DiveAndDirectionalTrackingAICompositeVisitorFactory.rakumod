# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_DiveAndDirectionalTrackingAICompositeVisitorFactory;

class org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAICompositeVisitorFactory is java::lang::Object {

    submethod TWEAK() { $jci_DiveAndDirectionalTrackingAICompositeVisitorFactory or org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAICompositeVisitorFactory.jclinit; }

    method jclinit() {
        return if $jci_DiveAndDirectionalTrackingAICompositeVisitorFactory;
        $jci_DiveAndDirectionalTrackingAICompositeVisitorFactory = True;
    }

    method initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory() {
        self;
    }

    method jinit_DiveAndDirectionalTrackingAICompositeVisitorFactory_0() {
        self.jinit_Object_0();
        self.initFields_DiveAndDirectionalTrackingAICompositeVisitorFactory();
        self;
    }
    method getInstance_1($diveBombAI is copy) {
        return JR.c('org::allbinary::logic::util::visitor::Visitor').getInstance_0();
    }
}


JR.register('org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAICompositeVisitorFactory', org::allbinary::game::ag::ai::DiveAndDirectionalTrackingAICompositeVisitorFactory);

