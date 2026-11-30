# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item.validation
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::Visitor;
my $jci_TextItemVisitor;

class org::allbinary::graphics::form::item::validation::TextItemVisitor is org::allbinary::logic::util::visitor::Visitor {

    submethod TWEAK() { $jci_TextItemVisitor or org::allbinary::graphics::form::item::validation::TextItemVisitor.jclinit; }

    method jclinit() {
        return if $jci_TextItemVisitor;
        $jci_TextItemVisitor = True;
        org::allbinary::logic::util::visitor::Visitor.jclinit;
    }

    method initFields_TextItemVisitor() {
        self;
    }
    method jinit_TextItemVisitor_0() {
        self.jinit_Visitor_0();
        self.initFields_TextItemVisitor();
        self;
    }
    method visit_1($anyType is copy) {
        my $value = $anyType;
        if (($value.length_0() < 2)) {
            return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE;
        } else {
            return JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE;
        }
    }
}


JR.register('org::allbinary::graphics::form::item::validation::TextItemVisitor', org::allbinary::graphics::form::item::validation::TextItemVisitor);

