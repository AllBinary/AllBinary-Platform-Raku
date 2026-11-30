# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
need java::lang::Exception;
my $jci_LicensingException;
my $jsf_LicensingException__serialVersionUID = 1;

class org::allbinary::logic::system::security::licensing::LicensingException is java::lang::Exception {

    submethod TWEAK() { $jci_LicensingException or org::allbinary::logic::system::security::licensing::LicensingException.jclinit; }

    method jclinit() {
        return if $jci_LicensingException;
        $jci_LicensingException = True;
        java::lang::Exception.jclinit;
    }
    method jsget_serialVersionUID() is rw { $jci_LicensingException or org::allbinary::logic::system::security::licensing::LicensingException.jclinit; $jsf_LicensingException__serialVersionUID }

    method initFields_LicensingException() {
        self;
    }
    method jinit_LicensingException_0() {
        self.jinit_Exception_0();
        self.initFields_LicensingException();
        self;
    }
    method jinit_LicensingException_1($msg is copy) {
        self.jinit_Exception_1($msg);
        self.initFields_LicensingException();
        self;
    }
}


JR.register('org::allbinary::logic::system::security::licensing::LicensingException', org::allbinary::logic::system::security::licensing::LicensingException);

