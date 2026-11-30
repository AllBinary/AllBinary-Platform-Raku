# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::globals::UrlGlobalsInterface;
my $jci_WebAppUrlGlobals;

class org::allbinary::globals::WebAppUrlGlobals is org::allbinary::globals::UrlGlobalsInterface {
    has $.jf_path is rw = Any;
    has $.jf_isWebappPathSet is rw = False;

    submethod TWEAK() { $jci_WebAppUrlGlobals or org::allbinary::globals::WebAppUrlGlobals.jclinit; }

    method jclinit() {
        return if $jci_WebAppUrlGlobals;
        $jci_WebAppUrlGlobals = True;
        org::allbinary::globals::UrlGlobalsInterface.jclinit;
    }

    method initFields_WebAppUrlGlobals() {
        $!jf_isWebappPathSet = False;
        self;
    }

    method jinit_WebAppUrlGlobals_0() {
        self.jinit_UrlGlobalsInterface_0();
        self.initFields_WebAppUrlGlobals();
        self;
    }
    method isTestingMode_0() {
        return JR.c('org::allbinary::business::init::InitInfo').getInstance_0().isTesting_0();
    }
    method getWebappPath_0() {
        return $!jf_path;
    }
    method setWebappPath_1($path is copy) {
        $path = $path;
        $!jf_isWebappPathSet = True;
    }
    method getTestHtmlPath_0() {
        return JR.c('org::allbinary::business::init::InitInfo').getInstance_0().getTestHtmlPath_0();
    }
    method getMainPath_0() {
        my $mainPath = JR.c('org::allbinary::business::init::InitInfo').getInstance_0().getMainPath_0();
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($mainPath))) {
            return $mainPath;
        } elsif ($!jf_isWebappPathSet) {
            return self.getWebappPath_0();
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Webapp Path is not set'));
        }
    }
}


JR.register('org::allbinary::globals::WebAppUrlGlobals', org::allbinary::globals::WebAppUrlGlobals);

