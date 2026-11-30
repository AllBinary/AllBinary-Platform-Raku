# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_PointFactory;
my $jsf_PointFactory__instance = Any;

class org::allbinary::graphics::PointFactory is java::lang::Object {
    has $.jf_ZERO_ZERO is rw = Any;

    submethod TWEAK() { $jci_PointFactory or org::allbinary::graphics::PointFactory.jclinit; }

    method jclinit() {
        return if $jci_PointFactory;
        $jci_PointFactory = True;
        $jsf_PointFactory__instance = JR.c('org::allbinary::graphics::PointFactory').new.jinit_PointFactory_0();
    }
    method jsget_instance() is rw { $jci_PointFactory or org::allbinary::graphics::PointFactory.jclinit; $jsf_PointFactory__instance }

    method initFields_PointFactory() {
        $!jf_ZERO_ZERO = self.createXYZ_3(0, 0, 0);
        self;
    }
    method getInstance_0() {
        $jci_PointFactory or org::allbinary::graphics::PointFactory.jclinit;
        return $jsf_PointFactory__instance;
    }
    method init_0() {
    }
    method jinit_PointFactory_0() {
        self.jinit_Object_0();
        self.initFields_PointFactory();
        self;
    }
    method createXY_2($x is copy, $y is copy) {
        return JR.c('org::allbinary::graphics::GPoint').new.jinit_GPoint_3($x, $y, 0);
    }
    method createXYZ_3($x is copy, $y is copy, $z is copy) {
        return JR.c('org::allbinary::graphics::GPoint').new.jinit_GPoint_3($x, $y, $z);
    }
}


JR.register('org::allbinary::graphics::PointFactory', org::allbinary::graphics::PointFactory);

