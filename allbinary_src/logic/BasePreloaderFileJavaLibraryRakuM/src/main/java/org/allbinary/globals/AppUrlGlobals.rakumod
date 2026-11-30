# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::globals::UrlGlobalsInterface;
my $jci_AppUrlGlobals;
my $jsf_AppUrlGlobals__NULL_APP_URL_GLOBALS = Any;

class org::allbinary::globals::AppUrlGlobals is org::allbinary::globals::UrlGlobalsInterface {
    has $.jf_path is rw = Any;

    submethod TWEAK() { $jci_AppUrlGlobals or org::allbinary::globals::AppUrlGlobals.jclinit; }

    method jclinit() {
        return if $jci_AppUrlGlobals;
        $jci_AppUrlGlobals = True;
        org::allbinary::globals::UrlGlobalsInterface.jclinit;
        $jsf_AppUrlGlobals__NULL_APP_URL_GLOBALS = JR.c('org::allbinary::globals::AppUrlGlobals').new.jinit_AppUrlGlobals_0();
    }
    method jsget_NULL_APP_URL_GLOBALS() is rw { $jci_AppUrlGlobals or org::allbinary::globals::AppUrlGlobals.jclinit; $jsf_AppUrlGlobals__NULL_APP_URL_GLOBALS }

    method initFields_AppUrlGlobals() {
        $!jf_path = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }

    method jinit_AppUrlGlobals_0() {
        self.jinit_UrlGlobalsInterface_0();
        self.initFields_AppUrlGlobals();
        self;
    }
    method isTestingMode_0() {
        return False;
    }
    method getWebappPath_0() {
        return $!jf_path;
    }
    method setWebappPath_1($path is copy) {
        $!jf_path = $path;
        if ((!(($!jf_path.endsWith_1("\\") || $!jf_path.endsWith_1('/'))))) {
            $!jf_path = (JR.s($!jf_path) ~ JR.s("\\"));
        }
    }
    method getTestHtmlPath_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getMainPath_0() {
        return $!jf_path;
    }
}


JR.register('org::allbinary::globals::AppUrlGlobals', org::allbinary::globals::AppUrlGlobals);

