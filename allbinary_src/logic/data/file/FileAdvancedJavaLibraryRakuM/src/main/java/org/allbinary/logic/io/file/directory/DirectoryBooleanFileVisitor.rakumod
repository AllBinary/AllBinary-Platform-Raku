# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::VisitorInterface;
my $jci_DirectoryBooleanFileVisitor;

class org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor is java::lang::Object does org::allbinary::logic::util::visitor::VisitorInterface {

    submethod TWEAK() { $jci_DirectoryBooleanFileVisitor or org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor.jclinit; }

    method jclinit() {
        return if $jci_DirectoryBooleanFileVisitor;
        $jci_DirectoryBooleanFileVisitor = True;
    }

    method initFields_DirectoryBooleanFileVisitor() {
        self;
    }
    method jinit_DirectoryBooleanFileVisitor_0() {
        self.jinit_Object_0();
        self.initFields_DirectoryBooleanFileVisitor();
        self;
    }
    multi method visit_1($anyType is copy) {
        return self.visit_1($anyType);
    }
    multi method visit_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        if ($file.isDirectory_0()) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor', org::allbinary::logic::io::file::directory::DirectoryBooleanFileVisitor);

