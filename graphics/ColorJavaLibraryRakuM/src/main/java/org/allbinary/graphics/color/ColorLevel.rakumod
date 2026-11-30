# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_ColorLevel;
my $jsf_ColorLevel__COLOR_MASK = JR.i32(0x00FFFFFF);
my $jsf_ColorLevel__MIN = JR.i32(0x44);
my $jsf_ColorLevel__AVG = JR.i32(0x77);
my $jsf_ColorLevel__LIGHT = JR.i32(0xAA);
my $jsf_ColorLevel__HIGH = JR.i32(0xEE);

class org::allbinary::graphics::color::ColorLevel is java::lang::Object {

    submethod TWEAK() { $jci_ColorLevel or org::allbinary::graphics::color::ColorLevel.jclinit; }

    method jclinit() {
        return if $jci_ColorLevel;
        $jci_ColorLevel = True;
    }
    method jsget_COLOR_MASK() is rw { $jci_ColorLevel or org::allbinary::graphics::color::ColorLevel.jclinit; $jsf_ColorLevel__COLOR_MASK }
    method jsget_MIN() is rw { $jci_ColorLevel or org::allbinary::graphics::color::ColorLevel.jclinit; $jsf_ColorLevel__MIN }
    method jsget_AVG() is rw { $jci_ColorLevel or org::allbinary::graphics::color::ColorLevel.jclinit; $jsf_ColorLevel__AVG }
    method jsget_LIGHT() is rw { $jci_ColorLevel or org::allbinary::graphics::color::ColorLevel.jclinit; $jsf_ColorLevel__LIGHT }
    method jsget_HIGH() is rw { $jci_ColorLevel or org::allbinary::graphics::color::ColorLevel.jclinit; $jsf_ColorLevel__HIGH }

    method initFields_ColorLevel() {
        self;
    }
    method jinit_ColorLevel_0() {
        self.jinit_Object_0();
        self.initFields_ColorLevel();
        self;
    }
}


JR.register('org::allbinary::graphics::color::ColorLevel', org::allbinary::graphics::color::ColorLevel);

