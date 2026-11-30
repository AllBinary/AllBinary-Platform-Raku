# Generated Code Do Not Modify
# package org.allbinary.layer
use v6.d;
need JR;
need java::lang::Object;
my $jci_Layer;
my $jsf_Layer__ID = Any;

class org::allbinary::layer::Layer is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_x is rw = 0;
    has $.jf_y is rw = 0;
    has $.jf_z is rw = 0;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;
    has $.jf_visible is rw = False;

    submethod TWEAK() { $jci_Layer or org::allbinary::layer::Layer.jclinit; }

    method jclinit() {
        return if $jci_Layer;
        $jci_Layer = True;
        $jsf_Layer__ID = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getAt_1(0);
    }
    method jsget_ID() is rw { $jci_Layer or org::allbinary::layer::Layer.jclinit; $jsf_Layer__ID }

    method initFields_Layer() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_z = 3;
        $!jf_visible = True;
        self;
    }
    method jinit_Layer_2($width is copy, $height is copy) {
        self.jinit_Object_0();
        self.initFields_Layer();
        self.setLayerWidth_1($width);
        self.setLayerHeight_1($height);
        self;
    }
    method setPosition_3($x is copy, $y is copy, $z is copy) {
        $!jf_x = $x;
        $!jf_y = $y;
        $!jf_z = $z;
    }
    method moveDXY_2($dx is copy, $dy is copy) {
        $!jf_x = JR.i32($!jf_x + $dx);
        $!jf_y = JR.i32($!jf_y + $dy);
    }
    method moveDXYZ_3($dx is copy, $dy is copy, $dz is copy) {
        $!jf_x = JR.i32($!jf_x + $dx);
        $!jf_y = JR.i32($!jf_y + $dy);
        $!jf_z = JR.i32($!jf_z + $dz);
    }
    method getXP_0() {
        return $!jf_x;
    }
    method getYP_0() {
        return $!jf_y;
    }
    method getZP_0() {
        return $!jf_z;
    }
    method getWidth_0() {
        return $!jf_width;
    }
    method getHeight_0() {
        return $!jf_height;
    }
    method getDepth_0() {
        return 0;
    }
    method setVisible_1($visible is copy) {
        $!jf_visible = $visible;
    }
    method isVisible_0() {
        return $!jf_visible;
    }
    method paint_1($graphics is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
        $!jf_logUtil.putF_3($commonStrings.jf_NOT_IMPLEMENTED, self, $canvasStrings.jf_PAINT);
    }
    method setLayerWidth_1($width is copy) {
        if (($width < 0)) {
            JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_0());
        }
        $!jf_width = $width;
    }
    method setLayerHeight_1($height is copy) {
        if (($height < 0)) {
            JR.throw(JR.c('java::lang::IllegalArgumentException').new.jinit_IllegalArgumentException_0());
        }
        $!jf_height = $height;
    }
    method toStringAppend_1($stringBuffer is copy) {
    }
}


JR.register('org::allbinary::layer::Layer', org::allbinary::layer::Layer);

