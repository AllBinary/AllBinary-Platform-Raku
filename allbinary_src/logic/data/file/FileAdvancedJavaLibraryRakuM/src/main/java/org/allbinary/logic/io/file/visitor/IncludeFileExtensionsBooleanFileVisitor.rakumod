# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.visitor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::io::file::visitor::BooleanFileVisitor;
my $jci_IncludeFileExtensionsBooleanFileVisitor;

class org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor is org::allbinary::logic::io::file::visitor::BooleanFileVisitor {

    submethod TWEAK() { $jci_IncludeFileExtensionsBooleanFileVisitor or org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor.jclinit; }

    method jclinit() {
        return if $jci_IncludeFileExtensionsBooleanFileVisitor;
        $jci_IncludeFileExtensionsBooleanFileVisitor = True;
        org::allbinary::logic::io::file::visitor::BooleanFileVisitor.jclinit;
    }

    method initFields_IncludeFileExtensionsBooleanFileVisitor() {
        self;
    }
    method jinit_IncludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList is copy) {
        self.jinit_BooleanFileVisitor_1($filterStringBasicArrayList);
        self.initFields_IncludeFileExtensionsBooleanFileVisitor();
        self;
    }
    multi method visit_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        if ((self.getFilterStringBasicArrayList_0().size_0() == 0)) {
            return False;
        }
        return self.org::allbinary::logic::io::file::visitor::BooleanFileVisitor::visit_1($file);
    }
    method visit_2($file is copy, $fileNameString is copy) {
        my $fileNameAndExtension = $file.getPath_0();
        if (($fileNameAndExtension.length_0() > $fileNameString.length_0())) {
            my $startIndex = JR.i32($fileNameAndExtension.length_0() - $fileNameString.length_0());
            my $fileName = $fileNameAndExtension.substring_1($startIndex);
            if (($fileName.compareTo_1($fileNameString) == 0)) {
                return True;
            }
        }
        return False;
    }
}


JR.register('org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor', org::allbinary::logic::io::file::visitor::IncludeFileExtensionsBooleanFileVisitor);

