# Generated Code Do Not Modify
# package org.allbinary.input.automation
use v6.d;
need JR;
need java::lang::Object;
my $jci_PointFactory;
my $jsf_PointFactory__pointArray = Any;

class org::allbinary::input::automation::PointFactory is java::lang::Object {

    submethod TWEAK() { $jci_PointFactory or org::allbinary::input::automation::PointFactory.jclinit; }

    method jclinit() {
        return if $jci_PointFactory;
        $jci_PointFactory = True;
        $jsf_PointFactory__pointArray = JR.newArray2(3000, 3000, Any);
    }
    method jsget_pointArray() is rw { $jci_PointFactory or org::allbinary::input::automation::PointFactory.jclinit; $jsf_PointFactory__pointArray }

    method initFields_PointFactory() {
        self;
    }
    method jinit_PointFactory_0() {
        self.jinit_Object_0();
        self.initFields_PointFactory();
        self;
    }
    method getInstance_2($x is copy, $y is copy) {
        $jci_PointFactory or org::allbinary::input::automation::PointFactory.jclinit;
        my $point = $jsf_PointFactory__pointArray[$x][$y];
        if ((!($point).defined)) {
            $jsf_PointFactory__pointArray[$x][$y] = JR.c('org::allbinary::input::automation::Point').new.jinit_Point_2($x, $y);
            $point = $jsf_PointFactory__pointArray[$x][$y];
        }
        return $point;
    }
}


JR.register('org::allbinary::input::automation::PointFactory', org::allbinary::input::automation::PointFactory);

