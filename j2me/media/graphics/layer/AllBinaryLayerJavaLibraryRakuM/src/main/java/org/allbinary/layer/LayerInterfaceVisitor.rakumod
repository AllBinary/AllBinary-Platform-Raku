# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerInterfaceVisitor;

role org::allbinary::layer::LayerInterfaceVisitor {
}

class org::allbinary::layer::LayerInterfaceVisitor_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_LayerInterfaceVisitor;
        $jci_LayerInterfaceVisitor = True;
    }
    
}


JR.register('org::allbinary::layer::LayerInterfaceVisitor', org::allbinary::layer::LayerInterfaceVisitor);
JR.register('org::allbinary::layer::LayerInterfaceVisitor_jstatics', org::allbinary::layer::LayerInterfaceVisitor_jstatics);
#jdeclare: visit_1

