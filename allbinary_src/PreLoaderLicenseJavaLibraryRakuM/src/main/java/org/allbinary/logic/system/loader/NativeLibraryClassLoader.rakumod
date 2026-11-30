# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
need java::lang::ClassLoader;
my $jci_NativeLibraryClassLoader;

class org::allbinary::logic::system::loader::NativeLibraryClassLoader is java::lang::ClassLoader {
    has $.jf_message is rw = Any;

    submethod TWEAK() { $jci_NativeLibraryClassLoader or org::allbinary::logic::system::loader::NativeLibraryClassLoader.jclinit; }

    method jclinit() {
        return if $jci_NativeLibraryClassLoader;
        $jci_NativeLibraryClassLoader = True;
        java::lang::ClassLoader.jclinit;
    }

    method initFields_NativeLibraryClassLoader() {
        $!jf_message = 'This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries';
        self;
    }
    method jinit_NativeLibraryClassLoader_1($parent is copy) {
        self.jinit_ClassLoader_1($parent);
        self.initFields_NativeLibraryClassLoader();
        self;
    }
}


JR.register('org::allbinary::logic::system::loader::NativeLibraryClassLoader', org::allbinary::logic::system::loader::NativeLibraryClassLoader);

