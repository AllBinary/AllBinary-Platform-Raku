# Generated Code Do Not Modify
# package dynamic
use v6.d;
need JR;
need java::lang::Object;
my $jci_NativeLibraryHelper;

class dynamic::NativeLibraryHelper is java::lang::Object {
    has $.jf_library is rw = Any;

    submethod TWEAK() { $jci_NativeLibraryHelper or dynamic::NativeLibraryHelper.jclinit; }

    method jclinit() {
        return if $jci_NativeLibraryHelper;
        $jci_NativeLibraryHelper = True;
    }

    method initFields_NativeLibraryHelper() {
        self;
    }
    method jinit_NativeLibraryHelper_1($library is copy) {
        self.jinit_Object_0();
        self.initFields_NativeLibraryHelper();
        $!jf_library = $library;
        self;
    }
    method load_0() {
        JR.c('java::lang::System').loadLibrary_1($!jf_library);
    }
}


JR.register('dynamic::NativeLibraryHelper', dynamic::NativeLibraryHelper);

