# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen
use v6.d;
need JR;
need java::lang::Object;
my $jci_DisplayPointScalar;
my $jsf_DisplayPointScalar__instance = Any;

class org::allbinary::graphics::displayable::screen::DisplayPointScalar is java::lang::Object {

    submethod TWEAK() { $jci_DisplayPointScalar or org::allbinary::graphics::displayable::screen::DisplayPointScalar.jclinit; }

    method jclinit() {
        return if $jci_DisplayPointScalar;
        $jci_DisplayPointScalar = True;
        $jsf_DisplayPointScalar__instance = JR.c('org::allbinary::graphics::displayable::screen::DisplayPointScalar').new.jinit_DisplayPointScalar_0();
    }
    method jsget_instance() is rw { $jci_DisplayPointScalar or org::allbinary::graphics::displayable::screen::DisplayPointScalar.jclinit; $jsf_DisplayPointScalar__instance }

    method initFields_DisplayPointScalar() {
        self;
    }

    method jinit_DisplayPointScalar_0() {
        self.jinit_Object_0();
        self.initFields_DisplayPointScalar();
        self;
    }
    method getInstance_0() {
        $jci_DisplayPointScalar or org::allbinary::graphics::displayable::screen::DisplayPointScalar.jclinit;
        return $jsf_DisplayPointScalar__instance;
    }
    method processX_1($value is copy) {
        return $value;
    }
    method processY_1($value is copy) {
        return $value;
    }
    method process_1($point is copy) {
        return $point;
    }
}


JR.register('org::allbinary::graphics::displayable::screen::DisplayPointScalar', org::allbinary::graphics::displayable::screen::DisplayPointScalar);

