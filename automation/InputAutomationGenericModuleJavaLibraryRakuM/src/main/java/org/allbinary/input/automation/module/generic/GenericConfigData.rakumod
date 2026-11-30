# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericConfigData;
my $jsf_GenericConfigData__RELATIVE_PATH = './';
my $jsf_GenericConfigData__CONFIG_PATH = 'modules/configs/';
my $jsf_GenericConfigData__MODULE_RELATIVE_PATH = Any;
my $jsf_GenericConfigData__GAME_MODULE_RELATIVE_PATH = Any;
my $jsf_GenericConfigData__MMO_GAME_MODULE_RELATIVE_PATH = Any;
my $jsf_GenericConfigData__FREE_MMO_GAME_MODULE_RELATIVE_PATH = 'free/';

class org::allbinary::input::automation::module::generic::GenericConfigData is java::lang::Object {

    submethod TWEAK() { $jci_GenericConfigData or org::allbinary::input::automation::module::generic::GenericConfigData.jclinit; }

    method jclinit() {
        return if $jci_GenericConfigData;
        $jci_GenericConfigData = True;
        $jsf_GenericConfigData__MODULE_RELATIVE_PATH = (JR.s((JR.s($jsf_GenericConfigData__RELATIVE_PATH) ~ JR.s($jsf_GenericConfigData__CONFIG_PATH))) ~ JR.s('allbinary/input/automation/module/'));
        $jsf_GenericConfigData__GAME_MODULE_RELATIVE_PATH = (JR.s($jsf_GenericConfigData__MODULE_RELATIVE_PATH) ~ JR.s('game/'));
        $jsf_GenericConfigData__MMO_GAME_MODULE_RELATIVE_PATH = (JR.s($jsf_GenericConfigData__GAME_MODULE_RELATIVE_PATH) ~ JR.s('mmog/'));
    }
    method jsget_RELATIVE_PATH() is rw { $jci_GenericConfigData or org::allbinary::input::automation::module::generic::GenericConfigData.jclinit; $jsf_GenericConfigData__RELATIVE_PATH }
    method jsget_CONFIG_PATH() is rw { $jci_GenericConfigData or org::allbinary::input::automation::module::generic::GenericConfigData.jclinit; $jsf_GenericConfigData__CONFIG_PATH }
    method jsget_MODULE_RELATIVE_PATH() is rw { $jci_GenericConfigData or org::allbinary::input::automation::module::generic::GenericConfigData.jclinit; $jsf_GenericConfigData__MODULE_RELATIVE_PATH }
    method jsget_GAME_MODULE_RELATIVE_PATH() is rw { $jci_GenericConfigData or org::allbinary::input::automation::module::generic::GenericConfigData.jclinit; $jsf_GenericConfigData__GAME_MODULE_RELATIVE_PATH }
    method jsget_MMO_GAME_MODULE_RELATIVE_PATH() is rw { $jci_GenericConfigData or org::allbinary::input::automation::module::generic::GenericConfigData.jclinit; $jsf_GenericConfigData__MMO_GAME_MODULE_RELATIVE_PATH }
    method jsget_FREE_MMO_GAME_MODULE_RELATIVE_PATH() is rw { $jci_GenericConfigData or org::allbinary::input::automation::module::generic::GenericConfigData.jclinit; $jsf_GenericConfigData__FREE_MMO_GAME_MODULE_RELATIVE_PATH }

    method initFields_GenericConfigData() {
        self;
    }
    method jinit_GenericConfigData_0() {
        self.jinit_Object_0();
        self.initFields_GenericConfigData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::generic::GenericConfigData', org::allbinary::input::automation::module::generic::GenericConfigData);

