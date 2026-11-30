# Generated Code Do Not Modify
# package org.allbinary.logic.java
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileExtensionData;
my $jsf_FileExtensionData__instance = Any;

class org::allbinary::logic::java::FileExtensionData is java::lang::Object {
    has $.jf_DOT_JAVA_SOURCE is rw = Any;
    has $.jf_JAVA_SOURCE is rw = Any;

    submethod TWEAK() { $jci_FileExtensionData or org::allbinary::logic::java::FileExtensionData.jclinit; }

    method jclinit() {
        return if $jci_FileExtensionData;
        $jci_FileExtensionData = True;
        $jsf_FileExtensionData__instance = JR.c('org::allbinary::logic::java::FileExtensionData').new.jinit_FileExtensionData_0();
    }
    method jsget_instance() is rw { $jci_FileExtensionData or org::allbinary::logic::java::FileExtensionData.jclinit; $jsf_FileExtensionData__instance }

    method initFields_FileExtensionData() {
        $!jf_DOT_JAVA_SOURCE = '.java';
        $!jf_JAVA_SOURCE = 'java';
        self;
    }
    method getInstance_0() {
        $jci_FileExtensionData or org::allbinary::logic::java::FileExtensionData.jclinit;
        return $jsf_FileExtensionData__instance;
    }
    method jinit_FileExtensionData_0() {
        self.jinit_Object_0();
        self.initFields_FileExtensionData();
        self;
    }
}


JR.register('org::allbinary::logic::java::FileExtensionData', org::allbinary::logic::java::FileExtensionData);

