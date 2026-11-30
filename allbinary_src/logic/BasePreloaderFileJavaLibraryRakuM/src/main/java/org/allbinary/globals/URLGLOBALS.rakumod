# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_URLGLOBALS;
my $jsf_URLGLOBALS__urlGlobalsInterface = Any;

class org::allbinary::globals::URLGLOBALS is java::lang::Object {

    submethod TWEAK() { $jci_URLGLOBALS or org::allbinary::globals::URLGLOBALS.jclinit; }

    method jclinit() {
        return if $jci_URLGLOBALS;
        $jci_URLGLOBALS = True;
        $jsf_URLGLOBALS__urlGlobalsInterface = JR.c('org::allbinary::globals::AppUrlGlobals').jsget_NULL_APP_URL_GLOBALS;
    }
    method jsget_urlGlobalsInterface() is rw { $jci_URLGLOBALS or org::allbinary::globals::URLGLOBALS.jclinit; $jsf_URLGLOBALS__urlGlobalsInterface }

    method initFields_URLGLOBALS() {
        self;
    }

    method jinit_URLGLOBALS_0() {
        self.jinit_Object_0();
        self.initFields_URLGLOBALS();
        self;
    }
    method init_1($urlGlobalsInterface is copy) {
        $jci_URLGLOBALS or org::allbinary::globals::URLGLOBALS.jclinit;
        $jsf_URLGLOBALS__urlGlobalsInterface = $urlGlobalsInterface;
    }
    method isTestingMode_0() {
        $jci_URLGLOBALS or org::allbinary::globals::URLGLOBALS.jclinit;
        return $jsf_URLGLOBALS__urlGlobalsInterface.isTestingMode_0();
    }
    method getWebappPath_0() {
        $jci_URLGLOBALS or org::allbinary::globals::URLGLOBALS.jclinit;
        return $jsf_URLGLOBALS__urlGlobalsInterface.getWebappPath_0();
    }
    method getTestHtmlPath_0() {
        $jci_URLGLOBALS or org::allbinary::globals::URLGLOBALS.jclinit;
        return $jsf_URLGLOBALS__urlGlobalsInterface.getTestHtmlPath_0();
    }
    method getMainPath_0() {
        $jci_URLGLOBALS or org::allbinary::globals::URLGLOBALS.jclinit;
        return $jsf_URLGLOBALS__urlGlobalsInterface.getMainPath_0();
    }
}


JR.register('org::allbinary::globals::URLGLOBALS', org::allbinary::globals::URLGLOBALS);

