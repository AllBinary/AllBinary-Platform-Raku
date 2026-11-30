# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_GPoint;
my $jsf_GPoint__POINT_LABEL = 'Point: ';

class org::allbinary::graphics::GPoint is java::lang::Object {
    has $.jf_x is rw = 0;
    has $.jf_y is rw = 0;
    has $.jf_z is rw = 0;

    submethod TWEAK() { $jci_GPoint or org::allbinary::graphics::GPoint.jclinit; }

    method jclinit() {
        return if $jci_GPoint;
        $jci_GPoint = True;
    }
    method jsget_POINT_LABEL() is rw { $jci_GPoint or org::allbinary::graphics::GPoint.jclinit; $jsf_GPoint__POINT_LABEL }

    method initFields_GPoint() {
        self;
    }
    method getInstance_1($point is copy) {
        $jci_GPoint or org::allbinary::graphics::GPoint.jclinit;
        return JR.c('org::allbinary::graphics::GPoint').new.jinit_GPoint_3($point.getX_0(), $point.getY_0(), $point.getZ_0());
    }
    method jinit_GPoint_3($x is copy, $y is copy, $z is copy) {
        self.jinit_Object_0();
        self.initFields_GPoint();
        $!jf_x = $x;
        $!jf_y = $y;
        $!jf_z = $z;
        self;
    }
    method getX_0() {
        return $!jf_x;
    }
    method getY_0() {
        return $!jf_y;
    }
    method getZ_0() {
        return $!jf_z;
    }
    method getRawX_0() {
        return $!jf_x;
    }
    method getRawY_0() {
        return $!jf_y;
    }
    method getRawZ_0() {
        return $!jf_z;
    }
    method toString_0() {
        return JR.c('org::allbinary::graphics::GPoint').toStringStatic_3(self.getX_0(), self.getY_0(), self.getZ_0());
    }
    method toStringStatic_3($x is copy, $y is copy, $z is copy) {
        $jci_GPoint or org::allbinary::graphics::GPoint.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $positionStrings = JR.c('org::allbinary::math::PositionStrings').getInstance_0();
        $stringBuffer.append_1($jsf_GPoint__POINT_LABEL);
        $stringBuffer.append_1($positionStrings.jf_X_LABEL);
        $stringBuffer.appendint_1($x);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Y_LABEL);
        $stringBuffer.appendint_1($y);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($positionStrings.jf_Z_LABEL);
        $stringBuffer.appendint_1($z);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::graphics::GPoint', org::allbinary::graphics::GPoint);

