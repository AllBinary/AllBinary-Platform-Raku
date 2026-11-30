# Generated Code Do Not Modify
# package org.allbinary.graphics.font
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::font::MyFontProcessor;
my $jci_UpdateMyFontProcessor;

class org::allbinary::graphics::font::UpdateMyFontProcessor is org::allbinary::graphics::font::MyFontProcessor {
    has $.jf_updateMeasurementProcessor is rw = Any;

    submethod TWEAK() { $jci_UpdateMyFontProcessor or org::allbinary::graphics::font::UpdateMyFontProcessor.jclinit; }

    method jclinit() {
        return if $jci_UpdateMyFontProcessor;
        $jci_UpdateMyFontProcessor = True;
        org::allbinary::graphics::font::MyFontProcessor.jclinit;
    }

    method initFields_UpdateMyFontProcessor() {
        self;
    }
    method jinit_UpdateMyFontProcessor_1($keyValueDrawCharArray is copy) {
        self.jinit_MyFontProcessor_0();
        self.initFields_UpdateMyFontProcessor();
        $!jf_updateMeasurementProcessor = $keyValueDrawCharArray;
        self;
    }
    method process_1($graphics is copy) {
        $!jf_updateMeasurementProcessor.updateMeasurement_1($graphics);
    }
}


JR.register('org::allbinary::graphics::font::UpdateMyFontProcessor', org::allbinary::graphics::font::UpdateMyFontProcessor);

