# Generated Code Do Not Modify
# package org.osgi.framework
use v6.d;
need JR;
need java::lang::Object;
my $jci_NullServiceReference;

class org::osgi::framework::NullServiceReference is java::lang::Object {

    submethod TWEAK() { $jci_NullServiceReference or org::osgi::framework::NullServiceReference.jclinit; }

    method jclinit() {
        return if $jci_NullServiceReference;
        $jci_NullServiceReference = True;
    }

    method initFields_NullServiceReference() {
        self;
    }

    method jinit_NullServiceReference_0() {
        self.jinit_Object_0();
        self.initFields_NullServiceReference();
        self;
    }
    method getProperty_1($key is copy) {
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method getPropertyKeys_0() {
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0();
    }
    method compareTo_1($o is copy) {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
}


JR.register('org::osgi::framework::NullServiceReference', org::osgi::framework::NullServiceReference);

