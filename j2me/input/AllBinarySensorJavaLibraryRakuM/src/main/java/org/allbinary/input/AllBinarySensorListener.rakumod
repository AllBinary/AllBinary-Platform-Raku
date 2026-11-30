# Generated Code Do Not Modify
# package org.allbinary.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_AllBinarySensorListener;

role org::allbinary::input::AllBinarySensorListener {
}

class org::allbinary::input::AllBinarySensorListener_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_AllBinarySensorListener;
        $jci_AllBinarySensorListener = True;
    }
    
}


JR.register('org::allbinary::input::AllBinarySensorListener', org::allbinary::input::AllBinarySensorListener);
JR.register('org::allbinary::input::AllBinarySensorListener_jstatics', org::allbinary::input::AllBinarySensorListener_jstatics);
#jdeclare: onSensorChange_0

