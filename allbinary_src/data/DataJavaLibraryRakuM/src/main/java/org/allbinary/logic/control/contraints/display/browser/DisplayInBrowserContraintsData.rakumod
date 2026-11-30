# Generated Code Do Not Modify
# package org.allbinary.logic.control.contraints.display.browser
use v6.d;
need JR;
need java::lang::Object;
my $jci_DisplayInBrowserContraintsData;
my $jsf_DisplayInBrowserContraintsData__NAME = 'DISPLAYBROWSERCONSTRAINTS_NAME';
my $jsf_DisplayInBrowserContraintsData__FRAMEABLE = 'DISPLAYBROWSERCONSTRAINTS_FRAMEABLE';
my $jsf_DisplayInBrowserContraintsData__MOUNTABLE = 'DISPLAYBROWSERCONSTRAINTS_MOUNTABLE';
my $jsf_DisplayInBrowserContraintsData__QUICKFRAMEABLE = 'DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE';
my $jsf_DisplayInBrowserContraintsData__MOUNTABLELINK = 'DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK';

class org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData is java::lang::Object {

    submethod TWEAK() { $jci_DisplayInBrowserContraintsData or org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData.jclinit; }

    method jclinit() {
        return if $jci_DisplayInBrowserContraintsData;
        $jci_DisplayInBrowserContraintsData = True;
    }
    method jsget_NAME() is rw { $jci_DisplayInBrowserContraintsData or org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData.jclinit; $jsf_DisplayInBrowserContraintsData__NAME }
    method jsget_FRAMEABLE() is rw { $jci_DisplayInBrowserContraintsData or org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData.jclinit; $jsf_DisplayInBrowserContraintsData__FRAMEABLE }
    method jsget_MOUNTABLE() is rw { $jci_DisplayInBrowserContraintsData or org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData.jclinit; $jsf_DisplayInBrowserContraintsData__MOUNTABLE }
    method jsget_QUICKFRAMEABLE() is rw { $jci_DisplayInBrowserContraintsData or org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData.jclinit; $jsf_DisplayInBrowserContraintsData__QUICKFRAMEABLE }
    method jsget_MOUNTABLELINK() is rw { $jci_DisplayInBrowserContraintsData or org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData.jclinit; $jsf_DisplayInBrowserContraintsData__MOUNTABLELINK }

    method initFields_DisplayInBrowserContraintsData() {
        self;
    }
    method jinit_DisplayInBrowserContraintsData_0() {
        self.jinit_Object_0();
        self.initFields_DisplayInBrowserContraintsData();
        self;
    }
}


JR.register('org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData', org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsData);

