# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
use v6.d;
need JR;
need java::lang::Object;
my $jci_ImageActionScriptOutputData;
my $jsf_ImageActionScriptOutputData__NAME = 'IMAGE_ACTION_OUTPUT_NAME';
my $jsf_ImageActionScriptOutputData__SAVE = 'SAVE_IMAGE_ACTION_OUTPUT_NAME';
my $jsf_ImageActionScriptOutputData__DISPLAY = 'DISPLAY_IMAGE_ACTION_OUTPUT_NAME';
my $jsf_ImageActionScriptOutputData__TYPE = 'TYPE_IMAGE_ACTION_OUTPUT_NAME';
my $jsf_ImageActionScriptOutputData__TYPES = 'TYPES_IMAGE_ACTION_OUTPUT_NAME';

class org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData is java::lang::Object {

    submethod TWEAK() { $jci_ImageActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData.jclinit; }

    method jclinit() {
        return if $jci_ImageActionScriptOutputData;
        $jci_ImageActionScriptOutputData = True;
    }
    method jsget_NAME() is rw { $jci_ImageActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData.jclinit; $jsf_ImageActionScriptOutputData__NAME }
    method jsget_SAVE() is rw { $jci_ImageActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData.jclinit; $jsf_ImageActionScriptOutputData__SAVE }
    method jsget_DISPLAY() is rw { $jci_ImageActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData.jclinit; $jsf_ImageActionScriptOutputData__DISPLAY }
    method jsget_TYPE() is rw { $jci_ImageActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData.jclinit; $jsf_ImageActionScriptOutputData__TYPE }
    method jsget_TYPES() is rw { $jci_ImageActionScriptOutputData or org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData.jclinit; $jsf_ImageActionScriptOutputData__TYPES }

    method initFields_ImageActionScriptOutputData() {
        self;
    }
    method jinit_ImageActionScriptOutputData_0() {
        self.jinit_Object_0();
        self.initFields_ImageActionScriptOutputData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData', org::allbinary::input::automation::module::actions::script::condition::processors::output::ImageActionScriptOutputData);

