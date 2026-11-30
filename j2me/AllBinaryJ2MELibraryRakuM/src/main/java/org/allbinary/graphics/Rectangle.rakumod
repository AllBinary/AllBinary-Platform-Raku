# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_Rectangle;

class org::allbinary::graphics::Rectangle is java::lang::Object {
    has $.jf_point is rw = Any;
    has $.jf_width is rw = 0;
    has $.jf_height is rw = 0;

    submethod TWEAK() { $jci_Rectangle or org::allbinary::graphics::Rectangle.jclinit; }

    method jclinit() {
        return if $jci_Rectangle;
        $jci_Rectangle = True;
    }

    method initFields_Rectangle() {
        self;
    }
    method jinit_Rectangle_3($point is copy, $width is copy, $height is copy) {
        self.jinit_Object_0();
        self.initFields_Rectangle();
        $!jf_point = $point;
        $!jf_width = $width;
        $!jf_height = $height;
        self;
    }
    method getPoint_0() {
        return $!jf_point;
    }
    method setPoint_1($point is copy) {
        $!jf_point = $point;
    }
    method getMaxX_0() {
        return JR.i32($!jf_point.getX_0() + $!jf_width);
    }
    method getMaxY_0() {
        return JR.i32($!jf_point.getY_0() + $!jf_height);
    }
    method getWidth_0() {
        return $!jf_width;
    }
    method setWidth_1($width is copy) {
        $!jf_width = $width;
    }
    method getHeight_0() {
        return $!jf_height;
    }
    method setHeight_1($height is copy) {
        $!jf_height = $height;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(self.getPoint_0().toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_WIDTH_LABEL);
        $stringBuffer.appendint_1(self.getWidth_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_HEIGHT_LABEL);
        $stringBuffer.appendint_1(self.getHeight_0());
        $stringBuffer.append_1(' MaxX: ');
        $stringBuffer.appendint_1(self.getMaxX_0());
        $stringBuffer.append_1(' MaxY: ');
        $stringBuffer.appendint_1(self.getMaxY_0());
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::graphics::Rectangle', org::allbinary::graphics::Rectangle);

