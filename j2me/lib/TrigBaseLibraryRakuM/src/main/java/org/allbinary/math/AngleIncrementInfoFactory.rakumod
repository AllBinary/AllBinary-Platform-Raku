# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_AngleIncrementInfoFactory;
my $jsf_AngleIncrementInfoFactory__instance = Any;

class org::allbinary::math::AngleIncrementInfoFactory is java::lang::Object {
    has $.jf_angleIncrementInfo is rw = Any;

    submethod TWEAK() { $jci_AngleIncrementInfoFactory or org::allbinary::math::AngleIncrementInfoFactory.jclinit; }

    method jclinit() {
        return if $jci_AngleIncrementInfoFactory;
        $jci_AngleIncrementInfoFactory = True;
        $jsf_AngleIncrementInfoFactory__instance = JR.c('org::allbinary::math::AngleIncrementInfoFactory').new.jinit_AngleIncrementInfoFactory_0();
    }
    method jsget_instance() is rw { $jci_AngleIncrementInfoFactory or org::allbinary::math::AngleIncrementInfoFactory.jclinit; $jsf_AngleIncrementInfoFactory__instance }

    method initFields_AngleIncrementInfoFactory() {
        $!jf_angleIncrementInfo = JR.newArray(JR.c('org::allbinary::math::AngleFactory').getInstance_0().jf_TOTAL_ANGLE, Any);
        self;
    }

    method jinit_AngleIncrementInfoFactory_0() {
        self.jinit_Object_0();
        self.initFields_AngleIncrementInfoFactory();
        self;
    }
    method getInstance_0() {
        $jci_AngleIncrementInfoFactory or org::allbinary::math::AngleIncrementInfoFactory.jclinit;
        return $jsf_AngleIncrementInfoFactory__instance;
    }
    method getAt_1($angleIncrement is copy) {
        my $halfAngleIncrement = (JR.shr($angleIncrement, 1));
        my $angleIncrementInfo = Any;
        my $angleIncrementInfoCanBeNull = $!jf_angleIncrementInfo[$halfAngleIncrement];
        if ((!($angleIncrementInfoCanBeNull).defined)) {
            $angleIncrementInfo = JR.c('org::allbinary::math::AngleIncrementInfo').new.jinit_AngleIncrementInfo_1($angleIncrement);
            $!jf_angleIncrementInfo[$halfAngleIncrement] = $angleIncrementInfo;
            return $angleIncrementInfo;
        } else {
            $angleIncrementInfo = $angleIncrementInfoCanBeNull;
        }
        return $angleIncrementInfo;
    }
}


JR.register('org::allbinary::math::AngleIncrementInfoFactory', org::allbinary::math::AngleIncrementInfoFactory);

