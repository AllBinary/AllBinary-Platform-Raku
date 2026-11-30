# Generated Code Do Not Modify
# package org.allbinary.globals
use v6.d;
need JR;
need java::lang::Object;
my $jci_UrlGlobalsInterface;

class org::allbinary::globals::UrlGlobalsInterface is java::lang::Object {

    submethod TWEAK() { $jci_UrlGlobalsInterface or org::allbinary::globals::UrlGlobalsInterface.jclinit; }

    method jclinit() {
        return if $jci_UrlGlobalsInterface;
        $jci_UrlGlobalsInterface = True;
    }

    method initFields_UrlGlobalsInterface() {
        self;
    }

    method jinit_UrlGlobalsInterface_0() {
        self.jinit_Object_0();
        self.initFields_UrlGlobalsInterface();
        self;
    }
    method getMainPath_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getTestHtmlPath_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method getWebappPath_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method isTestingMode_0() {
        return False;
    }
}


JR.register('org::allbinary::globals::UrlGlobalsInterface', org::allbinary::globals::UrlGlobalsInterface);

