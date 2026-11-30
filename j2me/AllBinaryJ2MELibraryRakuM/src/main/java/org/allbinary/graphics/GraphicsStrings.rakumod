# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_GraphicsStrings;
my $jsf_GraphicsStrings__instance = Any;

class org::allbinary::graphics::GraphicsStrings is java::lang::Object {
    has $.jf_ANIMATION is rw = Any;
    has $.jf_ANGLE is rw = Any;
    has $.jf_MOVEMENT_ANGLE is rw = Any;
    has $.jf_ROTATION is rw = Any;
    has $.jf_OPACITY is rw = Any;
    has $.jf_HTML is rw = Any;
    has $.jf_WIDTH is rw = Any;
    has $.jf_HEIGHT is rw = Any;

    submethod TWEAK() { $jci_GraphicsStrings or org::allbinary::graphics::GraphicsStrings.jclinit; }

    method jclinit() {
        return if $jci_GraphicsStrings;
        $jci_GraphicsStrings = True;
        $jsf_GraphicsStrings__instance = JR.c('org::allbinary::graphics::GraphicsStrings').new.jinit_GraphicsStrings_0();
    }
    method jsget_instance() is rw { $jci_GraphicsStrings or org::allbinary::graphics::GraphicsStrings.jclinit; $jsf_GraphicsStrings__instance }

    method initFields_GraphicsStrings() {
        $!jf_ANIMATION = 'animation';
        $!jf_ANGLE = 'angle';
        $!jf_MOVEMENT_ANGLE = 'movement_angle';
        $!jf_ROTATION = 'rotation';
        $!jf_OPACITY = 'opacity';
        $!jf_HTML = 'HTML';
        $!jf_WIDTH = 'width';
        $!jf_HEIGHT = 'height';
        self;
    }

    method jinit_GraphicsStrings_0() {
        self.jinit_Object_0();
        self.initFields_GraphicsStrings();
        self;
    }
    method getInstance_0() {
        $jci_GraphicsStrings or org::allbinary::graphics::GraphicsStrings.jclinit;
        return $jsf_GraphicsStrings__instance;
    }
}


JR.register('org::allbinary::graphics::GraphicsStrings', org::allbinary::graphics::GraphicsStrings);

