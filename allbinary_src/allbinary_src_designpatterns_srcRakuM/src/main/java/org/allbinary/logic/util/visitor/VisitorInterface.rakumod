# Generated Code Do Not Modify
# package org.allbinary.logic.util.visitor
use v6.d;
need JR;
need java::lang::Object;
my $jci_VisitorInterface;

role org::allbinary::logic::util::visitor::VisitorInterface {
}

class org::allbinary::logic::util::visitor::VisitorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_VisitorInterface;
        $jci_VisitorInterface = True;
    }
    
}


JR.register('org::allbinary::logic::util::visitor::VisitorInterface', org::allbinary::logic::util::visitor::VisitorInterface);
JR.register('org::allbinary::logic::util::visitor::VisitorInterface_jstatics', org::allbinary::logic::util::visitor::VisitorInterface_jstatics);
#jdeclare: visit_1

