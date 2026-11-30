# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template
use v6.d;
need JR;
need java::lang::Object;
my $jci_XslData;
my $jsf_XslData__instance = Any;

class org::allbinary::logic::visual::transform::template::XslData is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_ROOT_IMPORT_URI is rw = Any;

    submethod TWEAK() { $jci_XslData or org::allbinary::logic::visual::transform::template::XslData.jclinit; }

    method jclinit() {
        return if $jci_XslData;
        $jci_XslData = True;
        $jsf_XslData__instance = JR.c('org::allbinary::logic::visual::transform::template::XslData').new.jinit_XslData_0();
    }
    method jsget_instance() is rw { $jci_XslData or org::allbinary::logic::visual::transform::template::XslData.jclinit; $jsf_XslData__instance }

    method initFields_XslData() {
        $!jf_NAME = 'XSL_NAME';
        $!jf_ROOT_IMPORT_URI = 'ROOT_IMPORT_URI';
        self;
    }
    method getInstance_0() {
        $jci_XslData or org::allbinary::logic::visual::transform::template::XslData.jclinit;
        return $jsf_XslData__instance;
    }
    method jinit_XslData_0() {
        self.jinit_Object_0();
        self.initFields_XslData();
        self;
    }
}


JR.register('org::allbinary::logic::visual::transform::template::XslData', org::allbinary::logic::visual::transform::template::XslData);

