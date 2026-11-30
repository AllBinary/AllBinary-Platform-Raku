# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.filter
use v6.d;
need JR;
need java::lang::Object;
need java::io::FileFilter;
my $jci_VisitorFileFilter;

class org::allbinary::logic::io::file::filter::VisitorFileFilter is java::lang::Object does java::io::FileFilter {
    has $.jf_booleanVisitorInterface is rw = Any;

    submethod TWEAK() { $jci_VisitorFileFilter or org::allbinary::logic::io::file::filter::VisitorFileFilter.jclinit; }

    method jclinit() {
        return if $jci_VisitorFileFilter;
        $jci_VisitorFileFilter = True;
    }

    method initFields_VisitorFileFilter() {
        self;
    }
    method jinit_VisitorFileFilter_1($booleanVisitorInterface is copy) {
        self.jinit_Object_0();
        self.initFields_VisitorFileFilter();
        $!jf_booleanVisitorInterface = $booleanVisitorInterface;
        self;
    }
    multi method accept_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::File')) }) {
        my $abFile = JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFile_1($file);
        my $isFileAcceptable = ($!jf_booleanVisitorInterface.visit_1($abFile)).booleanValue_0();
        return ($isFileAcceptable || $file.isDirectory_0());
    }
    multi method accept_1($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        my $isFileAcceptable = ($!jf_booleanVisitorInterface.visit_1($file)).booleanValue_0();
        return ($isFileAcceptable || $file.isDirectory_0());
    }
}


JR.register('org::allbinary::logic::io::file::filter::VisitorFileFilter', org::allbinary::logic::io::file::filter::VisitorFileFilter);

