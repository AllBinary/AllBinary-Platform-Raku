# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.visitor
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::io::file::visitor::BooleanFileVisitor;
my $jci_ExcludeFileExtensionsBooleanFileVisitor;

class org::allbinary::logic::io::file::visitor::ExcludeFileExtensionsBooleanFileVisitor is org::allbinary::logic::io::file::visitor::BooleanFileVisitor {

    submethod TWEAK() { $jci_ExcludeFileExtensionsBooleanFileVisitor or org::allbinary::logic::io::file::visitor::ExcludeFileExtensionsBooleanFileVisitor.jclinit; }

    method jclinit() {
        return if $jci_ExcludeFileExtensionsBooleanFileVisitor;
        $jci_ExcludeFileExtensionsBooleanFileVisitor = True;
        org::allbinary::logic::io::file::visitor::BooleanFileVisitor.jclinit;
    }

    method initFields_ExcludeFileExtensionsBooleanFileVisitor() {
        self;
    }
    method jinit_ExcludeFileExtensionsBooleanFileVisitor_1($filterStringBasicArrayList is copy) {
        self.jinit_BooleanFileVisitor_1($filterStringBasicArrayList);
        self.initFields_ExcludeFileExtensionsBooleanFileVisitor();
        self;
    }
    multi method visit_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        if ((self.getFilterStringBasicArrayList_0().size_0() == 0)) {
            return True;
        }
        return self.org::allbinary::logic::io::file::visitor::BooleanFileVisitor::visit_1($file);
    }
    method visit_2($file is copy, $fileNameString is copy) {
        my $fileNameAndExtension = $file.getPath_0();
        if (($fileNameAndExtension.length_0() > $fileNameString.length_0())) {
            my $startIndex = JR.i32($fileNameAndExtension.length_0() - $fileNameString.length_0());
            my $fileName = $fileNameAndExtension.substring_1($startIndex);
            if (($fileName.compareTo_1($fileNameString) == 0)) {
                return False;
            }
        }
        return True;
    }
}


JR.register('org::allbinary::logic::io::file::visitor::ExcludeFileExtensionsBooleanFileVisitor', org::allbinary::logic::io::file::visitor::ExcludeFileExtensionsBooleanFileVisitor);

