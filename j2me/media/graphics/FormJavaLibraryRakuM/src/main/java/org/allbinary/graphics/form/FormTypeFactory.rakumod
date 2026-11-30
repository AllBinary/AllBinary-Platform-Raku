# Generated Code Do Not Modify
# package org.allbinary.graphics.form
use v6.d;
need JR;
need java::lang::Object;
my $jci_FormTypeFactory;
my $jsf_FormTypeFactory__instance = Any;

class org::allbinary::graphics::form::FormTypeFactory is java::lang::Object {
    has $.jf_UNK is rw = Any;
    has $.jf_NULL_FORM_TYPE is rw = Any;
    has $.jf_TEMP_HORIZONTAL_FORM is rw = Any;
    has $.jf_HORIZONTAL_FORM is rw = Any;
    has $.jf_VERTICAL_CENTER_FORM is rw = Any;

    submethod TWEAK() { $jci_FormTypeFactory or org::allbinary::graphics::form::FormTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_FormTypeFactory;
        $jci_FormTypeFactory = True;
        $jsf_FormTypeFactory__instance = JR.c('org::allbinary::graphics::form::FormTypeFactory').new.jinit_FormTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_FormTypeFactory or org::allbinary::graphics::form::FormTypeFactory.jclinit; $jsf_FormTypeFactory__instance }

    method initFields_FormTypeFactory() {
        $!jf_UNK = 'Unknown FormType';
        $!jf_NULL_FORM_TYPE = JR.c('org::allbinary::graphics::form::FormType').new.jinit_FormType_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_NULL_STRING);
        $!jf_TEMP_HORIZONTAL_FORM = JR.c('org::allbinary::graphics::form::FormType').new.jinit_FormType_1('TempHorizontal');
        $!jf_HORIZONTAL_FORM = JR.c('org::allbinary::graphics::form::FormType').new.jinit_FormType_1('Horizontal');
        $!jf_VERTICAL_CENTER_FORM = JR.c('org::allbinary::graphics::form::FormType').new.jinit_FormType_1('Vertical');
        self;
    }

    method jinit_FormTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_FormTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_FormTypeFactory or org::allbinary::graphics::form::FormTypeFactory.jclinit;
        return $jsf_FormTypeFactory__instance;
    }
    method getFormType_0() {
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $formType = Any;
        if ($displayInfo.isPortrait_0()) {
            $formType = $!jf_VERTICAL_CENTER_FORM;
        } else {
            $formType = $!jf_HORIZONTAL_FORM;
        }
        return $formType;
    }
}


JR.register('org::allbinary::graphics::form::FormTypeFactory', org::allbinary::graphics::form::FormTypeFactory);

