# Generated Code Do Not Modify
# package org.allbinary.game.ag.ai
use v6.d;
need JR;
need java::lang::Object;
my $jci_LastKeyAIVisitorFactory;
my $jsf_LastKeyAIVisitorFactory__instance = Any;

class org::allbinary::game::ag::ai::LastKeyAIVisitorFactory is java::lang::Object {

    submethod TWEAK() { $jci_LastKeyAIVisitorFactory or org::allbinary::game::ag::ai::LastKeyAIVisitorFactory.jclinit; }

    method jclinit() {
        return if $jci_LastKeyAIVisitorFactory;
        $jci_LastKeyAIVisitorFactory = True;
        $jsf_LastKeyAIVisitorFactory__instance = JR.c('org::allbinary::game::ag::ai::LastKeyAIVisitor').new.jinit_LastKeyAIVisitor_0();
    }
    method jsget_instance() is rw { $jci_LastKeyAIVisitorFactory or org::allbinary::game::ag::ai::LastKeyAIVisitorFactory.jclinit; $jsf_LastKeyAIVisitorFactory__instance }

    method initFields_LastKeyAIVisitorFactory() {
        self;
    }

    method jinit_LastKeyAIVisitorFactory_0() {
        self.jinit_Object_0();
        self.initFields_LastKeyAIVisitorFactory();
        self;
    }
    method getInstance_0() {
        $jci_LastKeyAIVisitorFactory or org::allbinary::game::ag::ai::LastKeyAIVisitorFactory.jclinit;
        return $jsf_LastKeyAIVisitorFactory__instance;
    }
}


JR.register('org::allbinary::game::ag::ai::LastKeyAIVisitorFactory', org::allbinary::game::ag::ai::LastKeyAIVisitorFactory);

