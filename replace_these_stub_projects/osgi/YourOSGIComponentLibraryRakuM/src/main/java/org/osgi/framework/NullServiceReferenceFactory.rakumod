# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullServiceReferenceFactory;
my $jsf_NullServiceReferenceFactory__instance = Any;

class org::osgi::framework::NullServiceReferenceFactory is java::lang::Object {
    has $.jf_NULL_SERVICE_REFERENCE is rw = Any;

    submethod TWEAK() { $jci_NullServiceReferenceFactory or org::osgi::framework::NullServiceReferenceFactory.jclinit; }

    method jclinit() {
        return if $jci_NullServiceReferenceFactory;
        $jci_NullServiceReferenceFactory = True;
        $jsf_NullServiceReferenceFactory__instance = JR.c('org::osgi::framework::NullServiceReferenceFactory').new.jinit_NullServiceReferenceFactory_0();
    }
    method jsget_instance() is rw { $jci_NullServiceReferenceFactory or org::osgi::framework::NullServiceReferenceFactory.jclinit; $jsf_NullServiceReferenceFactory__instance }

    method initFields_NullServiceReferenceFactory() {
        $!jf_NULL_SERVICE_REFERENCE = JR.c('org::osgi::framework::NullServiceReference').new.jinit_NullServiceReference_0();
        self;
    }

    method jinit_NullServiceReferenceFactory_0() {
        self.jinit_Object_0();
        self.initFields_NullServiceReferenceFactory();
        self;
    }
    method getInstance_0() {
        $jci_NullServiceReferenceFactory or org::osgi::framework::NullServiceReferenceFactory.jclinit;
        return $jsf_NullServiceReferenceFactory__instance;
    }
}


JR.register('org::osgi::framework::NullServiceReferenceFactory', org::osgi::framework::NullServiceReferenceFactory);

