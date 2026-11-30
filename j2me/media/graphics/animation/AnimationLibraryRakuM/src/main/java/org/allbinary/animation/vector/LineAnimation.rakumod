# Generated Code Do Not Modify
# package org.allbinary.animation.vector
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::animation::Animation;
need org::allbinary::graphics::color::ColorCompositeInterface;
need org::allbinary::layer::PositionInterface;
my $jci_LineAnimation;

class org::allbinary::animation::vector::LineAnimation is org::allbinary::animation::Animation does org::allbinary::graphics::color::ColorCompositeInterface does org::allbinary::layer::PositionInterface {
    has $.jf_newLine is rw = Any;
    has $.jf_tempLine is rw = Any;
    has $.jf_line is rw = Any;

    submethod TWEAK() { $jci_LineAnimation or org::allbinary::animation::vector::LineAnimation.jclinit; }

    method jclinit() {
        return if $jci_LineAnimation;
        $jci_LineAnimation = True;
        org::allbinary::animation::Animation.jclinit;
    }

    method initFields_LineAnimation() {
        $!jf_newLine = JR.newArray2(2, 2, 0);
        $!jf_tempLine = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY;
        $!jf_line = JR.newArray2(2, 2, 0);
        self;
    }
    method jinit_LineAnimation_1($basicColor is copy) {
        self.jinit_Animation_0();
        self.initFields_LineAnimation();
        self.setBasicColorP_1($basicColor);
        self;
    }
    method init_2($x is copy, $y is copy) {
        $!jf_newLine[0][0] = $x;
        $!jf_newLine[0][1] = $y;
        $!jf_newLine[1][0] = $x;
        $!jf_newLine[1][1] = $y;
        $!jf_tempLine = $!jf_line;
        $!jf_line = $!jf_newLine;
        $!jf_newLine = $!jf_tempLine;
    }
    method setPosition_3($x is copy, $y is copy, $z is copy) {
        $!jf_newLine[0][0] = $!jf_line[1][0];
        $!jf_newLine[0][1] = $!jf_line[1][1];
        $!jf_newLine[1][0] = $x;
        $!jf_newLine[1][1] = $y;
        $!jf_tempLine = $!jf_line;
        $!jf_line = $!jf_newLine;
        $!jf_newLine = $!jf_tempLine;
    }
    method paintXY_3($graphics is copy, $x is copy, $y is copy) {
        my $currentLine = $!jf_line;
        self.jf_basicSetColorUtil.setBasicColorP3_3($graphics, self.getBasicColorP_0(), self.getColor_0());
        $graphics.drawLine_4($currentLine[0][0], $currentLine[0][1], $currentLine[1][0], $currentLine[1][1]);
    }
    method nextFrame_0() {
    }
    method getBasicColorP_0() {
        return self.org::allbinary::animation::Animation::getBasicColorP_0();
    }
    method setBasicColorP_1($basicColor is copy) {
        self.org::allbinary::animation::Animation::setBasicColorP_1($basicColor);
    }
}


JR.register('org::allbinary::animation::vector::LineAnimation', org::allbinary::animation::vector::LineAnimation);

