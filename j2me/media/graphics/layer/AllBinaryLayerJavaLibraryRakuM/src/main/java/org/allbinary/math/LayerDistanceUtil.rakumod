# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_LayerDistanceUtil;
my $jsf_LayerDistanceUtil__instance = Any;

class org::allbinary::math::LayerDistanceUtil is java::lang::Object {
    has $.jf_mathUtil is rw = Any;

    submethod TWEAK() { $jci_LayerDistanceUtil or org::allbinary::math::LayerDistanceUtil.jclinit; }

    method jclinit() {
        return if $jci_LayerDistanceUtil;
        $jci_LayerDistanceUtil = True;
        $jsf_LayerDistanceUtil__instance = JR.c('org::allbinary::math::LayerDistanceUtil').new.jinit_LayerDistanceUtil_0();
    }
    method jsget_instance() is rw { $jci_LayerDistanceUtil or org::allbinary::math::LayerDistanceUtil.jclinit; $jsf_LayerDistanceUtil__instance }

    method initFields_LayerDistanceUtil() {
        $!jf_mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        self;
    }

    method jinit_LayerDistanceUtil_0() {
        self.jinit_Object_0();
        self.initFields_LayerDistanceUtil();
        self;
    }
    method getInstance_0() {
        $jci_LayerDistanceUtil or org::allbinary::math::LayerDistanceUtil.jclinit;
        return $jsf_LayerDistanceUtil__instance;
    }
    method getDistance_2($layerInterface is copy, $layerInterface2 is copy) {
        my $dx = JR.i32((JR.i32($layerInterface.getXP_0() + $layerInterface.getHalfWidth_0())) - (JR.i32($layerInterface2.getXP_0() + $layerInterface2.getHalfWidth_0())));
        my $dy = JR.i32((JR.i32($layerInterface.getYP_0() + $layerInterface.getHalfHeight_0())) - (JR.i32($layerInterface2.getYP_0() + $layerInterface2.getHalfHeight_0())));
        return $!jf_mathUtil.sqrt_1(JR.i32((JR.i32($dx * $dx)) + (JR.i32($dy * $dy))));
    }
    method getDistance3D_2($layerInterface is copy, $layerInterface2 is copy) {
        my $dx = JR.i32((JR.i32($layerInterface.getXP_0() + $layerInterface.getHalfWidth_0())) - (JR.i32($layerInterface2.getXP_0() + $layerInterface2.getHalfWidth_0())));
        my $dy = JR.i32((JR.i32($layerInterface.getYP_0() + $layerInterface.getHalfHeight_0())) - (JR.i32($layerInterface2.getYP_0() + $layerInterface2.getHalfHeight_0())));
        my $dz = JR.i32((JR.i32($layerInterface.getZP_0() + $layerInterface.getHalfDepth_0())) - (JR.i32($layerInterface2.getZP_0() + $layerInterface2.getHalfDepth_0())));
        return $!jf_mathUtil.sqrt_1(JR.i32(JR.i32((JR.i32($dx * $dx)) + (JR.i32($dy * $dy))) + (JR.i32($dz * $dz))));
    }
    method getDistanceAt_2($layerInterface is copy, $point is copy) {
        my $dx = JR.i32($layerInterface.getXP_0() - $point.getX_0());
        my $dy = JR.i32($layerInterface.getYP_0() - $point.getY_0());
        return $!jf_mathUtil.sqrt_1(JR.i32((JR.i32($dx * $dx)) + (JR.i32($dy * $dy))));
    }
}


JR.register('org::allbinary::math::LayerDistanceUtil', org::allbinary::math::LayerDistanceUtil);

