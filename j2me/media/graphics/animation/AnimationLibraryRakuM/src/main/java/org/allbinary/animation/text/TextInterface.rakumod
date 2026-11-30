# Generated Code Do Not Modify
# package org.allbinary.animation.text
use v6.d;
need JR;
need java::lang::Object;
my $jci_TextInterface;

role org::allbinary::animation::text::TextInterface {
}

class org::allbinary::animation::text::TextInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_TextInterface;
        $jci_TextInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::animation::text::TextInterface', org::allbinary::animation::text::TextInterface);
JR.register('org::allbinary::animation::text::TextInterface_jstatics', org::allbinary::animation::text::TextInterface_jstatics);
#jdeclare: setTextWithOnMeasure_2 getText_0 setText_1 getFontHeight_0 getWidth_0

