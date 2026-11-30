# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
use v6.d;
need JR;
need java::lang::Object;
my $jci_NativeLibraryHelperWrapper;

class org::allbinary::logic::system::loader::NativeLibraryHelperWrapper is java::lang::Object {
    has $.jf_libraryName is rw = Any;
    has $.jf_loader is rw = Any;
    has $.jf_anyType is rw = Any;

    submethod TWEAK() { $jci_NativeLibraryHelperWrapper or org::allbinary::logic::system::loader::NativeLibraryHelperWrapper.jclinit; }

    method jclinit() {
        return if $jci_NativeLibraryHelperWrapper;
        $jci_NativeLibraryHelperWrapper = True;
    }

    method initFields_NativeLibraryHelperWrapper() {
        self;
    }
    method jinit_NativeLibraryHelperWrapper_1($libraryName is copy) {
        self.jinit_Object_0();
        self.initFields_NativeLibraryHelperWrapper();
        self.setLibraryName_1($libraryName);
        self;
    }
    method load_0() {
        my $params = JR.newArray(1, Any);
        $params[0] = self.getLibraryName_0();
        my $classes = JR.newArray(1, Any);
        $classes[0] = JR.getClass(self.getLibraryName_0());
        $!jf_loader = JR.c('org::allbinary::logic::system::loader::NativeLibraryClassLoader').new.jinit_NativeLibraryClassLoader_1(JR.getClass(self).getClassLoader_0());
        my $myClass = $!jf_loader.loadClass_1('dynamic.NativeLibraryHelper');
        my $constructor = $myClass.getConstructor_1($classes);
        $!jf_anyType = $constructor.newInstance_1($params);
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $method = JR.getClass($!jf_anyType).getMethod_2($commonStrings.jf_LOAD, Any);
        $method.invoke_2($!jf_anyType, Any);
    }
    method unload_0() {
        $!jf_anyType = Any;
        $!jf_loader = Any;
        JR.c('java::lang::System').gc_0();
        JR.c('java::lang::System').gc_0();
    }
    method toString_0() {
        return (JR.s('Library: ') ~ JR.str(self.getLibraryName_0()));
    }
    method getLibraryName_0() {
        return $!jf_libraryName;
    }
    method setLibraryName_1($libraryName is copy) {
        $!jf_libraryName = $libraryName;
    }
}


JR.register('org::allbinary::logic::system::loader::NativeLibraryHelperWrapper', org::allbinary::logic::system::loader::NativeLibraryHelperWrapper);

