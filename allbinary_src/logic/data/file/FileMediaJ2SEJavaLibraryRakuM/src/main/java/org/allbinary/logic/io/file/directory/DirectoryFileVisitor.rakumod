# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::util::visitor::VisitorInterface;
need java::io::FileFilter;
my $jci_DirectoryFileVisitor;

class org::allbinary::logic::io::file::directory::DirectoryFileVisitor is java::lang::Object does org::allbinary::logic::util::visitor::VisitorInterface does java::io::FileFilter {

    submethod TWEAK() { $jci_DirectoryFileVisitor or org::allbinary::logic::io::file::directory::DirectoryFileVisitor.jclinit; }

    method jclinit() {
        return if $jci_DirectoryFileVisitor;
        $jci_DirectoryFileVisitor = True;
    }

    method initFields_DirectoryFileVisitor() {
        self;
    }
    method jinit_DirectoryFileVisitor_0() {
        self.jinit_Object_0();
        self.initFields_DirectoryFileVisitor();
        self;
    }
    method accept_1($arg0 is copy) {
        return (self.visit_1($arg0)).booleanValue_0();
    }
    method visit_1($anyType is copy) {
        my $file = $anyType;
        my $index = 1;
        my $aFile = $file.getParentFile_0();
        while ((((($aFile = $aFile.getParentFile_0()))).defined)) {
            JR.inc('INT', $index, 1);
        }
        if (($file.isDirectory_0() && ($index < 5))) {
            return True;
        }
        return False;
    }
}


JR.register('org::allbinary::logic::io::file::directory::DirectoryFileVisitor', org::allbinary::logic::io::file::directory::DirectoryFileVisitor);

