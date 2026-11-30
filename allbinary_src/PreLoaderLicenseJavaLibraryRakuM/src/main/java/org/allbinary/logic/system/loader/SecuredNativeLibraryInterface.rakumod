# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
my $jci_SecuredNativeLibraryInterface;

role org::allbinary::logic::system::loader::SecuredNativeLibraryInterface {
}

class org::allbinary::logic::system::loader::SecuredNativeLibraryInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_SecuredNativeLibraryInterface;
        $jci_SecuredNativeLibraryInterface = True;
    }
    
    
    
    
    
}


JR.register('org::allbinary::logic::system::loader::SecuredNativeLibraryInterface', org::allbinary::logic::system::loader::SecuredNativeLibraryInterface);
JR.register('org::allbinary::logic::system::loader::SecuredNativeLibraryInterface_jstatics', org::allbinary::logic::system::loader::SecuredNativeLibraryInterface_jstatics);
#jdeclare: load_0 unload_0 unlock_1 getLibraryName_0 getName_0

