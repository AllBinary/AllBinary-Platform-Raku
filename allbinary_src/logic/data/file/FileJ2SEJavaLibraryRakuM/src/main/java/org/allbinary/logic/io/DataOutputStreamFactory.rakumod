# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_DataOutputStreamFactory;
my $jsf_DataOutputStreamFactory__instance = Any;

class org::allbinary::logic::io::DataOutputStreamFactory is java::lang::Object {

    submethod TWEAK() { $jci_DataOutputStreamFactory or org::allbinary::logic::io::DataOutputStreamFactory.jclinit; }

    method jclinit() {
        return if $jci_DataOutputStreamFactory;
        $jci_DataOutputStreamFactory = True;
        $jsf_DataOutputStreamFactory__instance = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').new.jinit_DataOutputStreamFactory_0();
    }
    method jsget_instance() is rw { $jci_DataOutputStreamFactory or org::allbinary::logic::io::DataOutputStreamFactory.jclinit; $jsf_DataOutputStreamFactory__instance }

    method initFields_DataOutputStreamFactory() {
        self;
    }

    method jinit_DataOutputStreamFactory_0() {
        self.jinit_Object_0();
        self.initFields_DataOutputStreamFactory();
        self;
    }
    method getInstance_0() {
        $jci_DataOutputStreamFactory or org::allbinary::logic::io::DataOutputStreamFactory.jclinit;
        return $jsf_DataOutputStreamFactory__instance;
    }
    method getInstanceForAbFile_1($file is copy) {
        my $idFileOutputStream = JR.c('org::allbinary::logic::io::AbFileOutputStream').createFromAbFile_1($file);
        my $idOutData = JR.c('org::allbinary::logic::io::AbDataOutputStream').new.jinit_AbDataOutputStream_1($idFileOutputStream);
        return $idOutData;
    }
    method getInstance_2($filePath is copy, $fileName is copy) {
        my $fileStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
        my $fileOutputStream = $fileStreamFactory.getFileOutputStreamInstance_2($filePath, $fileName);
        my $idOutData = JR.c('org::allbinary::logic::io::AbDataOutputStream').new.jinit_AbDataOutputStream_1($fileOutputStream);
        return $idOutData;
    }
}


JR.register('org::allbinary::logic::io::DataOutputStreamFactory', org::allbinary::logic::io::DataOutputStreamFactory);

