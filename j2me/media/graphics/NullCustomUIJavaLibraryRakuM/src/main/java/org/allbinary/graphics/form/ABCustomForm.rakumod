# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::form::CustomScreen;
my $jci_ABCustomForm;

class org::allbinary::graphics::form::ABCustomForm is org::allbinary::graphics::form::CustomScreen {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_ABCustomForm or org::allbinary::graphics::form::ABCustomForm.jclinit; }

    method jclinit() {
        return if $jci_ABCustomForm;
        $jci_ABCustomForm = True;
        org::allbinary::graphics::form::CustomScreen.jclinit;
    }

    method initFields_ABCustomForm() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_ABCustomForm_4($title is copy, $items is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        self.jinit_CustomScreen_0();
        self.initFields_ABCustomForm();
        self;
    }
    method getAllitems_0() {
        return JR.newArray(0, Any);
    }
    method size_0() {
        return 0;
    }
    method setSelectedIndex_1($index is copy) {
    }
    method getSelectedIndex_0() {
        return 0;
    }
    method deleteAll_0() {
    }
    method delete_1($itemNum is copy) {
    }
    method append_1($item is copy) {
        return JR.i32(-1);
    }
    method insert_2($itemNum is copy, $item is copy) {
    }
    method set_2($itemNum is copy, $item is copy) {
    }
    method get_1($itemNum is copy) {
        return JR.c('org::allbinary::graphics::form::item::ABCustomItem').getNullInstance_0();
    }
    method getWidth_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method paint_1($graphics is copy) {
    }
    method getTitle_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
}


JR.register('org::allbinary::graphics::form::ABCustomForm', org::allbinary::graphics::form::ABCustomForm);

