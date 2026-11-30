# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileStreamFactory;
my $jsf_FileStreamFactory__SINGLETON = Any;

class org::allbinary::logic::io::FileStreamFactory is java::lang::Object {

    submethod TWEAK() { $jci_FileStreamFactory or org::allbinary::logic::io::FileStreamFactory.jclinit; }

    method jclinit() {
        return if $jci_FileStreamFactory;
        $jci_FileStreamFactory = True;
        $jsf_FileStreamFactory__SINGLETON = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_SINGLETON() is rw { $jci_FileStreamFactory or org::allbinary::logic::io::FileStreamFactory.jclinit; $jsf_FileStreamFactory__SINGLETON }

    method initFields_FileStreamFactory() {
        self;
    }
    method getInstance_0() {
        $jci_FileStreamFactory or org::allbinary::logic::io::FileStreamFactory.jclinit;
        if ((JR.same($jsf_FileStreamFactory__SINGLETON, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_FileStreamFactory__SINGLETON = JR.c('org::allbinary::logic::io::FileStreamFactory').new.jinit_FileStreamFactory_0();
        }
        return $jsf_FileStreamFactory__SINGLETON;
    }
    method jinit_FileStreamFactory_0() {
        self.jinit_Object_0();
        self.initFields_FileStreamFactory();
        self;
    }
    method getFileInputStreamInstance_2($path is copy, $fileName is copy) {
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($path, $fileName);
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
        return JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
    }
    method getFileOutputStreamInstance_2($path is copy, $fileName is copy) {
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($path, $fileName);
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
        if ($file.exists_0()) {
            $file.delete_0();
            $file.createNewFile_0();
        }
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').createFromAbFile_1($file);
    }
    method delete_2($path is copy, $fileName is copy) {
        my $FILEABPATH = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($path, $fileName);
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($FILEABPATH);
        $file.delete_0();
    }
}


JR.register('org::allbinary::logic::io::FileStreamFactory', org::allbinary::logic::io::FileStreamFactory);

