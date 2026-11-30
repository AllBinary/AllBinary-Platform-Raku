# Generated Code Do Not Modify
# package org.allbinary.game.canvas
use v6.d;
need JR;
need java::lang::Object;
my $jci_ABToGBUtil;
my $jsf_ABToGBUtil__instance = Any;

class org::allbinary::game::canvas::ABToGBUtil is java::lang::Object {
    has $.jf_abCanvas is rw = Any;
    has $.jf_allBinaryGameLayerManager is rw = Any;

    submethod TWEAK() { $jci_ABToGBUtil or org::allbinary::game::canvas::ABToGBUtil.jclinit; }

    method jclinit() {
        return if $jci_ABToGBUtil;
        $jci_ABToGBUtil = True;
        $jsf_ABToGBUtil__instance = JR.c('org::allbinary::game::canvas::ABToGBUtil').new.jinit_ABToGBUtil_0();
    }
    method jsget_instance() is rw { $jci_ABToGBUtil or org::allbinary::game::canvas::ABToGBUtil.jclinit; $jsf_ABToGBUtil__instance }

    method initFields_ABToGBUtil() {
        $!jf_abCanvas = JR.c('javax::microedition::lcdui::NullCanvas').jsget_NULL_CANVAS;
        $!jf_allBinaryGameLayerManager = JR.c('org::allbinary::game::layer::AllBinaryGameLayerManager').getNullInstance_0();
        self;
    }

    method jinit_ABToGBUtil_0() {
        self.jinit_Object_0();
        self.initFields_ABToGBUtil();
        self;
    }
    method getInstance_0() {
        $jci_ABToGBUtil or org::allbinary::game::canvas::ABToGBUtil.jclinit;
        return $jsf_ABToGBUtil__instance;
    }
}


JR.register('org::allbinary::game::canvas::ABToGBUtil', org::allbinary::game::canvas::ABToGBUtil);

