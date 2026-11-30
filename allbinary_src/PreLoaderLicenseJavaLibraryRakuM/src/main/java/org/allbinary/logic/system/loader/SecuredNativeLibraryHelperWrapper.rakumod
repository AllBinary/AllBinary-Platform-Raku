# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::system::loader::NativeLibraryHelperWrapper;
my $jci_SecuredNativeLibraryHelperWrapper;

class org::allbinary::logic::system::loader::SecuredNativeLibraryHelperWrapper is org::allbinary::logic::system::loader::NativeLibraryHelperWrapper {
    has $.jf_securedNativeLibraryInterface is rw = Any;

    submethod TWEAK() { $jci_SecuredNativeLibraryHelperWrapper or org::allbinary::logic::system::loader::SecuredNativeLibraryHelperWrapper.jclinit; }

    method jclinit() {
        return if $jci_SecuredNativeLibraryHelperWrapper;
        $jci_SecuredNativeLibraryHelperWrapper = True;
        org::allbinary::logic::system::loader::NativeLibraryHelperWrapper.jclinit;
    }

    method initFields_SecuredNativeLibraryHelperWrapper() {
        self;
    }
    method jinit_SecuredNativeLibraryHelperWrapper_1($securedNativeLibraryInterface is copy) {
        self.jinit_NativeLibraryHelperWrapper_1($securedNativeLibraryInterface.getLibraryName_0());
        self.initFields_SecuredNativeLibraryHelperWrapper();
        $!jf_securedNativeLibraryInterface = $securedNativeLibraryInterface;
        self;
    }
    method unlock_1($abeClientInformation is copy) {
        return $!jf_securedNativeLibraryInterface.unlock_1(JR.c('org::allbinary::logic::system::security::AbKeys').getInstance_0().getKey_2($abeClientInformation, $!jf_securedNativeLibraryInterface.getName_0()));
    }
}


JR.register('org::allbinary::logic::system::loader::SecuredNativeLibraryHelperWrapper', org::allbinary::logic::system::loader::SecuredNativeLibraryHelperWrapper);

