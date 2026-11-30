# Generated Code Do Not Modify
# package org.allbinary.game.paint
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorFillPaintableFactory;
my $jsf_ColorFillPaintableFactory__instance = Any;

class org::allbinary::game::paint::ColorFillPaintableFactory is java::lang::Object {

    submethod TWEAK() { $jci_ColorFillPaintableFactory or org::allbinary::game::paint::ColorFillPaintableFactory.jclinit; }

    method jclinit() {
        return if $jci_ColorFillPaintableFactory;
        $jci_ColorFillPaintableFactory = True;
        $jsf_ColorFillPaintableFactory__instance = JR.c('org::allbinary::game::paint::ColorFillPaintableFactory').new.jinit_ColorFillPaintableFactory_0();
    }
    method jsget_instance() is rw { $jci_ColorFillPaintableFactory or org::allbinary::game::paint::ColorFillPaintableFactory.jclinit; $jsf_ColorFillPaintableFactory__instance }

    method initFields_ColorFillPaintableFactory() {
        self;
    }

    method jinit_ColorFillPaintableFactory_0() {
        self.jinit_Object_0();
        self.initFields_ColorFillPaintableFactory();
        self;
    }
    method getInstance_0() {
        $jci_ColorFillPaintableFactory or org::allbinary::game::paint::ColorFillPaintableFactory.jclinit;
        return $jsf_ColorFillPaintableFactory__instance;
    }
    method getInstance_2($basicColor is copy, $forThreedCanvas is copy) {
        my $operatingSystem = JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0();
        if ($operatingSystem.isOverScan_0()) {
            return JR.c('org::allbinary::game::paint::OverScanColorFillPaintable').new.jinit_OverScanColorFillPaintable_1($basicColor);
        } else {
            return JR.c('org::allbinary::game::paint::ColorFillPaintable').new.jinit_ColorFillPaintable_1($basicColor);
        }
    }
}


JR.register('org::allbinary::game::paint::ColorFillPaintableFactory', org::allbinary::game::paint::ColorFillPaintableFactory);

