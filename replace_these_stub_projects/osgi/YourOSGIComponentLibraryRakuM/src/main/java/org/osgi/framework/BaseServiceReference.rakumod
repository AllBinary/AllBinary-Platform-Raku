# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
need org::osgi::framework::ServiceReference;
my $jci_BaseServiceReference;

class org::osgi::framework::BaseServiceReference is java::lang::Object does org::osgi::framework::ServiceReference {

    submethod TWEAK() { $jci_BaseServiceReference or org::osgi::framework::BaseServiceReference.jclinit; }

    method jclinit() {
        return if $jci_BaseServiceReference;
        $jci_BaseServiceReference = True;
    }

    method initFields_BaseServiceReference() {
        self;
    }

    method jinit_BaseServiceReference_0() {
        self.jinit_Object_0();
        self.initFields_BaseServiceReference();
        self;
    }
    method getProperty_1($key is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method getPropertyKeys_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method compareTo_1($o is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::osgi::framework::BaseServiceReference', org::osgi::framework::BaseServiceReference);

