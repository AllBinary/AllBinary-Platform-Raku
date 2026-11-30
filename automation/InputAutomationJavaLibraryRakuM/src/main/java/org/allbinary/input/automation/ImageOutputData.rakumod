# Generated Code Do Not Modify
# package org.allbinary.input.automation
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageOutputData;
my $jsf_ImageOutputData__SAVE_PATH = Any;

class org::allbinary::input::automation::ImageOutputData is java::lang::Object {

    submethod TWEAK() { $jci_ImageOutputData or org::allbinary::input::automation::ImageOutputData.jclinit; }

    method jclinit() {
        return if $jci_ImageOutputData;
        $jci_ImageOutputData = True;
        $jsf_ImageOutputData__SAVE_PATH = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('java::lang::System').getProperty_1('user.dir')).appendchar_1(JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0().jf_SEPARATORCHAR).append_1('saves').appendchar_1(JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0().jf_SEPARATORCHAR).toString_0();
    }
    method jsget_SAVE_PATH() is rw { $jci_ImageOutputData or org::allbinary::input::automation::ImageOutputData.jclinit; $jsf_ImageOutputData__SAVE_PATH }

    method initFields_ImageOutputData() {
        self;
    }
    method jinit_ImageOutputData_0() {
        self.jinit_Object_0();
        self.initFields_ImageOutputData();
        self;
    }
}


JR.register('org::allbinary::input::automation::ImageOutputData', org::allbinary::input::automation::ImageOutputData);

