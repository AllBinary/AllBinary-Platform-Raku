# Generated Code Do Not Modify
# package org.allbinary.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameGlobalsFactory;
my $jsf_GameGlobalsFactory__instance = Any;

class org::allbinary::canvas::GameGlobalsFactory is java::lang::Object {
    has $.jf_newCanvas is rw = False;
    has $.jf_newDisplaybleTime is rw = 0;
    has $.jf_point is rw = Any;

    submethod TWEAK() { $jci_GameGlobalsFactory or org::allbinary::canvas::GameGlobalsFactory.jclinit; }

    method jclinit() {
        return if $jci_GameGlobalsFactory;
        $jci_GameGlobalsFactory = True;
        $jsf_GameGlobalsFactory__instance = JR.c('org::allbinary::canvas::GameGlobalsFactory').new.jinit_GameGlobalsFactory_0();
    }
    method jsget_instance() is rw { $jci_GameGlobalsFactory or org::allbinary::canvas::GameGlobalsFactory.jclinit; $jsf_GameGlobalsFactory__instance }

    method initFields_GameGlobalsFactory() {
        $!jf_newCanvas = True;
        $!jf_newDisplaybleTime = JR.c('java::lang::Integer').jsget_MIN_VALUE;
        $!jf_point = JR.c('org::allbinary::graphics::PointFactory').getInstance_0().jf_ZERO_ZERO;
        self;
    }

    method jinit_GameGlobalsFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameGlobalsFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameGlobalsFactory or org::allbinary::canvas::GameGlobalsFactory.jclinit;
        return $jsf_GameGlobalsFactory__instance;
    }
}


JR.register('org::allbinary::canvas::GameGlobalsFactory', org::allbinary::canvas::GameGlobalsFactory);

