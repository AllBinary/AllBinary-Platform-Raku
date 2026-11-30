# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::color::BasicColorCompositeSetterInterface;
my $jci_ColorCompositeInterface;

role org::allbinary::graphics::color::ColorCompositeInterface does org::allbinary::graphics::color::BasicColorCompositeSetterInterface {
}

class org::allbinary::graphics::color::ColorCompositeInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_ColorCompositeInterface;
        $jci_ColorCompositeInterface = True;
    }
    
}


JR.register('org::allbinary::graphics::color::ColorCompositeInterface', org::allbinary::graphics::color::ColorCompositeInterface);
JR.register('org::allbinary::graphics::color::ColorCompositeInterface_jstatics', org::allbinary::graphics::color::ColorCompositeInterface_jstatics);
#jdeclare: getBasicColorP_0

