# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_ThrustAIVisitorFactory;
my $jsf_ThrustAIVisitorFactory__instance = Any;

class org::allbinary::game::ag::ai::ThrustAIVisitorFactory is java::lang::Object {

    submethod TWEAK() { $jci_ThrustAIVisitorFactory or org::allbinary::game::ag::ai::ThrustAIVisitorFactory.jclinit; }

    method jclinit() {
        return if $jci_ThrustAIVisitorFactory;
        $jci_ThrustAIVisitorFactory = True;
        $jsf_ThrustAIVisitorFactory__instance = JR.c('org::allbinary::game::ag::ai::ThrustAIVisitor').new.jinit_ThrustAIVisitor_0();
    }
    method jsget_instance() is rw { $jci_ThrustAIVisitorFactory or org::allbinary::game::ag::ai::ThrustAIVisitorFactory.jclinit; $jsf_ThrustAIVisitorFactory__instance }

    method initFields_ThrustAIVisitorFactory() {
        self;
    }

    method jinit_ThrustAIVisitorFactory_0() {
        self.jinit_Object_0();
        self.initFields_ThrustAIVisitorFactory();
        self;
    }
    method getInstance_0() {
        $jci_ThrustAIVisitorFactory or org::allbinary::game::ag::ai::ThrustAIVisitorFactory.jclinit;
        return $jsf_ThrustAIVisitorFactory__instance;
    }
}


JR.register('org::allbinary::game::ag::ai::ThrustAIVisitorFactory', org::allbinary::game::ag::ai::ThrustAIVisitorFactory);

