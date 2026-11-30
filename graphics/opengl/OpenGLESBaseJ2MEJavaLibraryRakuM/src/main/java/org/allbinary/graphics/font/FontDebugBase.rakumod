# Generated Code Do Not Modify
# package org.allbinary.graphics.font
use v6.d;
need JR;
need java::lang::Object;
my $jci_FontDebugBase;
my $jsf_FontDebugBase__instanceBase = Any;

class org::allbinary::graphics::font::FontDebugBase is java::lang::Object {
    has $.jf_SET_FONT is rw = Any;

    submethod TWEAK() { $jci_FontDebugBase or org::allbinary::graphics::font::FontDebugBase.jclinit; }

    method jclinit() {
        return if $jci_FontDebugBase;
        $jci_FontDebugBase = True;
        $jsf_FontDebugBase__instanceBase = JR.c('org::allbinary::graphics::font::FontDebugBase').new.jinit_FontDebugBase_0();
    }
    method jsget_instanceBase() is rw { $jci_FontDebugBase or org::allbinary::graphics::font::FontDebugBase.jclinit; $jsf_FontDebugBase__instanceBase }

    method initFields_FontDebugBase() {
        $!jf_SET_FONT = 'setFont';
        self;
    }

    method jinit_FontDebugBase_0() {
        self.jinit_Object_0();
        self.initFields_FontDebugBase();
        self;
    }
    method getInstance_0() {
        $jci_FontDebugBase or org::allbinary::graphics::font::FontDebugBase.jclinit;
        return $jsf_FontDebugBase__instanceBase;
    }
    method debugMetrics_4($currentFont is copy, $convertedTextSize is copy, $displayMetrics is copy, $stringBuffer is copy) {
    }
    method debugDpi_2($densityDpi is copy, $stringBuffer is copy) {
    }
    method debugDimension_4($currentFont is copy, $convertedTextSize is copy, $longestDimensionTotalPixels is copy, $stringBuffer is copy) {
    }
}


JR.register('org::allbinary::graphics::font::FontDebugBase', org::allbinary::graphics::font::FontDebugBase);

