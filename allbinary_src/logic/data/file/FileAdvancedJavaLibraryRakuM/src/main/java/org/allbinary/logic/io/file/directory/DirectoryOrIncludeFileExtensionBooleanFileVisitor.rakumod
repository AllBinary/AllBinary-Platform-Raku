# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor;
my $jci_DirectoryOrIncludeFileExtensionBooleanFileVisitor;

class org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor is org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor {
    has $.jf_includesString is rw = Any;

    submethod TWEAK() { $jci_DirectoryOrIncludeFileExtensionBooleanFileVisitor or org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor.jclinit; }

    method jclinit() {
        return if $jci_DirectoryOrIncludeFileExtensionBooleanFileVisitor;
        $jci_DirectoryOrIncludeFileExtensionBooleanFileVisitor = True;
        org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor.jclinit;
    }

    method initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor() {
        self;
    }
    method jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1($filterStringBasicArrayList is copy) {
        self.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList);
        self.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor();
        $!jf_includesString = Any;
        self;
    }
    method jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2($filterStringBasicArrayList is copy, $includesString is copy) {
        self.jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList);
        self.initFields_DirectoryOrIncludeFileExtensionBooleanFileVisitor();
        $!jf_includesString = $includesString;
        self;
    }
    multi method visit_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        if ($file.isDirectory_0()) {
            return True;
        }
        if (((!($!jf_includesString).defined) || ($file.getAbsolutePath_0().indexOf_1($!jf_includesString) >= 0))) {
            return self.org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor::visit_1($file);
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor', org::allbinary::logic::io::file::directory::DirectoryOrIncludeFileExtensionBooleanFileVisitor);

