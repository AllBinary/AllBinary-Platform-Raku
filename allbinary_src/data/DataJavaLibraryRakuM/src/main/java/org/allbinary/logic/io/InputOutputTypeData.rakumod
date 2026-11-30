# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputOutputTypeData;
my $jsf_InputOutputTypeData__instance = Any;

class org::allbinary::logic::io::InputOutputTypeData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_FILE is rw = Any;
    has $.jf_RESPONSE is rw = Any;
    has $.jf_DB is rw = Any;
    has $.jf_JSP is rw = Any;
    has $.jf_JSP_FRAGMENT is rw = Any;
    has $.jf_PHP is rw = Any;
    has $.jf_ASP is rw = Any;
    has $.jf_PL is rw = Any;
    has $.jf_DEFAULT is rw = Any;
    has $.jf_DEFAULT_FRAGMENT is rw = Any;

    submethod TWEAK() { $jci_InputOutputTypeData or org::allbinary::logic::io::InputOutputTypeData.jclinit; }

    method jclinit() {
        return if $jci_InputOutputTypeData;
        $jci_InputOutputTypeData = True;
        $jsf_InputOutputTypeData__instance = JR.c('org::allbinary::logic::io::InputOutputTypeData').new.jinit_InputOutputTypeData_0();
    }
    method jsget_instance() is rw { $jci_InputOutputTypeData or org::allbinary::logic::io::InputOutputTypeData.jclinit; $jsf_InputOutputTypeData__instance }

    method initFields_InputOutputTypeData() {
        $!jf_NAME = 'INPUT_OUTPUT_TYPE_NAME';
        $!jf_FILE = 'INPUT_OUTPUT_TYPE_FILE';
        $!jf_RESPONSE = 'INPUT_OUTPUT_TYPE_RESPONSE';
        $!jf_DB = 'INPUT_OUTPUT_TYPE_DB';
        $!jf_JSP = 'jsp';
        $!jf_JSP_FRAGMENT = 'jspf';
        $!jf_PHP = 'php';
        $!jf_ASP = 'asp';
        $!jf_PL = 'pl';
        $!jf_DEFAULT = $!jf_JSP;
        $!jf_DEFAULT_FRAGMENT = $!jf_JSP_FRAGMENT;
        self;
    }
    method getInstance_0() {
        $jci_InputOutputTypeData or org::allbinary::logic::io::InputOutputTypeData.jclinit;
        return $jsf_InputOutputTypeData__instance;
    }
    method jinit_InputOutputTypeData_0() {
        self.jinit_Object_0();
        self.initFields_InputOutputTypeData();
        self;
    }
}


JR.register('org::allbinary::logic::io::InputOutputTypeData', org::allbinary::logic::io::InputOutputTypeData);

