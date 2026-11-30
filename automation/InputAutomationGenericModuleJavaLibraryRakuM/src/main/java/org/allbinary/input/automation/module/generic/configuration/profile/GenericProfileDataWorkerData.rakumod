# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfileDataWorkerData;
my $jsf_GenericProfileDataWorkerData__NAME = 'GENERIC_PROFILE_DATA_WORKER_NAME';

class org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData is java::lang::Object {

    submethod TWEAK() { $jci_GenericProfileDataWorkerData or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileDataWorkerData;
        $jci_GenericProfileDataWorkerData = True;
    }
    method jsget_NAME() is rw { $jci_GenericProfileDataWorkerData or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData.jclinit; $jsf_GenericProfileDataWorkerData__NAME }

    method initFields_GenericProfileDataWorkerData() {
        self;
    }
    method jinit_GenericProfileDataWorkerData_0() {
        self.jinit_Object_0();
        self.initFields_GenericProfileDataWorkerData();
        self;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData', org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData);

