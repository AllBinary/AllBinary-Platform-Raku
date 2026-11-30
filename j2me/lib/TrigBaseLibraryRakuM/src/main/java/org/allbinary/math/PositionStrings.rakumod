# Generated Code Do Not Modify
# package org.allbinary.math
use v6.d;
need JR;
need java::lang::Object;
my $jci_PositionStrings;
my $jsf_PositionStrings__instance = Any;

class org::allbinary::math::PositionStrings is java::lang::Object {
    has $.jf_X is rw = Any;
    has $.jf_Y is rw = Any;
    has $.jf_X_LABEL is rw = Any;
    has $.jf_Y_LABEL is rw = Any;
    has $.jf_Z_LABEL is rw = Any;
    has $.jf_DX_LABEL is rw = Any;
    has $.jf_DY_LABEL is rw = Any;
    has $.jf_DZ_LABEL is rw = Any;

    submethod TWEAK() { $jci_PositionStrings or org::allbinary::math::PositionStrings.jclinit; }

    method jclinit() {
        return if $jci_PositionStrings;
        $jci_PositionStrings = True;
        $jsf_PositionStrings__instance = JR.c('org::allbinary::math::PositionStrings').new.jinit_PositionStrings_0();
    }
    method jsget_instance() is rw { $jci_PositionStrings or org::allbinary::math::PositionStrings.jclinit; $jsf_PositionStrings__instance }

    method initFields_PositionStrings() {
        $!jf_X = 'x';
        $!jf_Y = 'y';
        $!jf_X_LABEL = 'x: ';
        $!jf_Y_LABEL = 'y: ';
        $!jf_Z_LABEL = 'z: ';
        $!jf_DX_LABEL = 'dx: ';
        $!jf_DY_LABEL = 'dy: ';
        $!jf_DZ_LABEL = 'dz: ';
        self;
    }

    method jinit_PositionStrings_0() {
        self.jinit_Object_0();
        self.initFields_PositionStrings();
        self;
    }
    method getInstance_0() {
        $jci_PositionStrings or org::allbinary::math::PositionStrings.jclinit;
        return $jsf_PositionStrings__instance;
    }
}


JR.register('org::allbinary::math::PositionStrings', org::allbinary::math::PositionStrings);

