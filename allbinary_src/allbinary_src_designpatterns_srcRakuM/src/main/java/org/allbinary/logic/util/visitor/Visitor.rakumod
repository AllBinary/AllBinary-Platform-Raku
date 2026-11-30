# Generated Code Do Not Modify
# package org.allbinary.logic.util.visitor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::VisitorInterface;
my $jci_Visitor;
my $jsf_Visitor__instance = Any;

class org::allbinary::logic::util::visitor::Visitor is java::lang::Object does org::allbinary::logic::util::visitor::VisitorInterface {
    has $.jf_nullUtil is rw = Any;

    submethod TWEAK() { $jci_Visitor or org::allbinary::logic::util::visitor::Visitor.jclinit; }

    method jclinit() {
        return if $jci_Visitor;
        $jci_Visitor = True;
        $jsf_Visitor__instance = JR.c('org::allbinary::logic::util::visitor::Visitor').new.jinit_Visitor_0();
    }
    method jsget_instance() is rw { $jci_Visitor or org::allbinary::logic::util::visitor::Visitor.jclinit; $jsf_Visitor__instance }

    method initFields_Visitor() {
        $!jf_nullUtil = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
        self;
    }

    method jinit_Visitor_0() {
        self.jinit_Object_0();
        self.initFields_Visitor();
        self;
    }
    method visit_1($anyType is copy) {
        return $!jf_nullUtil.jf_NULL_OBJECT;
    }
    method getInstance_0() {
        $jci_Visitor or org::allbinary::logic::util::visitor::Visitor.jclinit;
        return $jsf_Visitor__instance;
    }
}


JR.register('org::allbinary::logic::util::visitor::Visitor', org::allbinary::logic::util::visitor::Visitor);

