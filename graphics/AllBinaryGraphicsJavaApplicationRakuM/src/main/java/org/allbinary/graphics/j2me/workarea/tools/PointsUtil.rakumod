# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
use v6.d;
need JR;
need java::lang::Object;
my $jci_PointsUtil;
my $jsf_PointsUtil__instance = Any;

class org::allbinary::graphics::j2me::workarea::tools::PointsUtil is java::lang::Object {

    submethod TWEAK() { $jci_PointsUtil or org::allbinary::graphics::j2me::workarea::tools::PointsUtil.jclinit; }

    method jclinit() {
        return if $jci_PointsUtil;
        $jci_PointsUtil = True;
        $jsf_PointsUtil__instance = JR.c('org::allbinary::graphics::j2me::workarea::tools::PointsUtil').new.jinit_PointsUtil_0();
    }
    method jsget_instance() is rw { $jci_PointsUtil or org::allbinary::graphics::j2me::workarea::tools::PointsUtil.jclinit; $jsf_PointsUtil__instance }

    method initFields_PointsUtil() {
        self;
    }

    method jinit_PointsUtil_0() {
        self.jinit_Object_0();
        self.initFields_PointsUtil();
        self;
    }
    method getInstance_0() {
        $jci_PointsUtil or org::allbinary::graphics::j2me::workarea::tools::PointsUtil.jclinit;
        return $jsf_PointsUtil__instance;
    }
    method doTransforms_3($pointVector is copy, $angle is copy, $fulcrumPoint is copy) {
        return JR.c('org::allbinary::animation::VectorRotationGenerator').getInstance_0().getListAtAngle_4($fulcrumPoint.getX_0(), $fulcrumPoint.getY_0(), $pointVector, JR.c('org::allbinary::math::AngleFactory').getInstance_0().getAt_1($angle.intValue_0()));
    }
}


JR.register('org::allbinary::graphics::j2me::workarea::tools::PointsUtil', org::allbinary::graphics::j2me::workarea::tools::PointsUtil);

