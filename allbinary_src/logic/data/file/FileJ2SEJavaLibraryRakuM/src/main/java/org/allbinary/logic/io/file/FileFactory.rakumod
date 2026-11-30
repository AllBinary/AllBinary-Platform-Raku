# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileFactory;
my $jsf_FileFactory__instance = Any;

class org::allbinary::logic::io::file::FileFactory is java::lang::Object {

    submethod TWEAK() { $jci_FileFactory or org::allbinary::logic::io::file::FileFactory.jclinit; }

    method jclinit() {
        return if $jci_FileFactory;
        $jci_FileFactory = True;
        $jsf_FileFactory__instance = JR.c('org::allbinary::logic::io::file::FileFactory').new.jinit_FileFactory_0();
    }
    method jsget_instance() is rw { $jci_FileFactory or org::allbinary::logic::io::file::FileFactory.jclinit; $jsf_FileFactory__instance }

    method initFields_FileFactory() {
        self;
    }

    method jinit_FileFactory_0() {
        self.jinit_Object_0();
        self.initFields_FileFactory();
        self;
    }
    method getInstance_0() {
        $jci_FileFactory or org::allbinary::logic::io::file::FileFactory.jclinit;
        return $jsf_FileFactory__instance;
    }
    method getInstance_1($filePath is copy) {
        return JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromRawPath_1($filePath);
    }
    method getInstance_2($file is copy, $childFilePath is copy) {
        return JR.c('org::allbinary::logic::io::file::AbFile').createAbFileWithChild_2($file, $childFilePath);
    }
    method isFile_1($path is copy) {
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path);
        if ($file.exists_0()) {
            return True;
        } else {
            return False;
        }
    }
}


JR.register('org::allbinary::logic::io::file::FileFactory', org::allbinary::logic::io::file::FileFactory);

