# Generated Code Do Not Modify
# package org.allbinary.data.generator
use v6.d;
need JR;
need java::lang::Object;
my $jci_IdGeneratorInterface;

role org::allbinary::data::generator::IdGeneratorInterface {
}

class org::allbinary::data::generator::IdGeneratorInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_IdGeneratorInterface;
        $jci_IdGeneratorInterface = True;
    }
    
}


JR.register('org::allbinary::data::generator::IdGeneratorInterface', org::allbinary::data::generator::IdGeneratorInterface);
JR.register('org::allbinary::data::generator::IdGeneratorInterface_jstatics', org::allbinary::data::generator::IdGeneratorInterface_jstatics);
#jdeclare: getNext_0

