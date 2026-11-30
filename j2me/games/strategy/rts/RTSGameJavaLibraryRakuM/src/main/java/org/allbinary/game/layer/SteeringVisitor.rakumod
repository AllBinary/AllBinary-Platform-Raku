# Generated Code Do Not Modify
# package org.allbinary.game.layer
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_SteeringVisitor;

class org::allbinary::game::layer::SteeringVisitor is org::allbinary::logic::util::visitor::Visitor {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_SteeringVisitor or org::allbinary::game::layer::SteeringVisitor.jclinit; }

    method jclinit() {
        return if $jci_SteeringVisitor;
        $jci_SteeringVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_SteeringVisitor() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_SteeringVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_SteeringVisitor();
        self;
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::game::layer::SteeringVisitor', org::allbinary::game::layer::SteeringVisitor);

