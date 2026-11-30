# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_AllCommandsVisitor;

class org::allbinary::graphics::form::item::validation::AllCommandsVisitor is org::allbinary::logic::util::visitor::Visitor {

    submethod TWEAK() { $jci_AllCommandsVisitor or org::allbinary::graphics::form::item::validation::AllCommandsVisitor.jclinit; }

    method jclinit() {
        return if $jci_AllCommandsVisitor;
        $jci_AllCommandsVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_AllCommandsVisitor() {
        self;
    }
    method jinit_AllCommandsVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_AllCommandsVisitor();
        self;
    }
    method visit_1($anyType is copy) {
        return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
    }
}


JR.register('org::allbinary::graphics::form::item::validation::AllCommandsVisitor', org::allbinary::graphics::form::item::validation::AllCommandsVisitor);

