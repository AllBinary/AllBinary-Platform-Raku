# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_Line;

class org::allbinary::graphics::Line is java::lang::Object {
    has $.jf_p1 is rw = Any;
    has $.jf_p2 is rw = Any;
    has $.jf_deltaX is rw = 0e0;
    has $.jf_deltaY is rw = 0e0;

    submethod TWEAK() { $jci_Line or org::allbinary::graphics::Line.jclinit; }

    method jclinit() {
        return if $jci_Line;
        $jci_Line = True;
    }

    method initFields_Line() {
        self;
    }
    method jinit_Line_2($p1 is copy, $p2 is copy) {
        self.jinit_Object_0();
        self.initFields_Line();
        $!jf_p1 = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        $!jf_p2 = $!jf_p1;
        self.setP1_1($p1);
        self.setP2_1($p2);
        self;
    }
    method getGradient_0() {
        return JR.ddiv(self.getDeltaY_0(), self.getDeltaX_0());
    }
    method update_0() {
        $!jf_deltaX = (JR.d(self.getP1_0().getX_0()) - JR.d(self.getP2_0().getX_0()));
        $!jf_deltaY = (JR.d(self.getP1_0().getY_0()) - JR.d(self.getP2_0().getY_0()));
    }
    method getDeltaX_0() {
        return $!jf_deltaX;
    }
    method getDeltaY_0() {
        return $!jf_deltaY;
    }
    method getP1_0() {
        return $!jf_p1;
    }
    method getP2_0() {
        return $!jf_p2;
    }
    method setP1_1($p1 is copy) {
        $!jf_p1 = $p1;
        self.update_0();
    }
    method setP2_1($p2 is copy) {
        $!jf_p2 = $p2;
        self.update_0();
    }
}


JR.register('org::allbinary::graphics::Line', org::allbinary::graphics::Line);

