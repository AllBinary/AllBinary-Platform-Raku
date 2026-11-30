# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileStreamFactory;
my $jsf_FileStreamFactory__SINGLETON = Any;

class org::allbinary::logic::io::FileStreamFactory is java::lang::Object {
    has $.jf_context is rw = Any;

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
            $jsf_FileStreamFactory__SINGLETON = JR.c('org::allbinary::logic::io::FileStreamFactory').new.jinit_FileStreamFactory_1(JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0());
        }
        return $jsf_FileStreamFactory__SINGLETON;
    }
    method jinit_FileStreamFactory_1($context is copy) {
        self.jinit_Object_0();
        self.initFields_FileStreamFactory();
        $!jf_context = $context;
        self;
    }
    method getFileInputStreamInstance_2($path is copy, $fileName is copy) {
        return JR.c('org::allbinary::logic::io::AbFileInputStream').new.jinit_AbFileInputStream_1(self.getContext_0().openFileInput_1($fileName));
    }
    method getFileOutputStreamInstance_2($path is copy, $fileName is copy) {
        my $context = self.getContext_0();
        $context.deleteFile_1($fileName);
        return JR.c('org::allbinary::logic::io::AbFileOutputStream').new.jinit_AbFileOutputStream_1($context.openFileOutput_2($fileName, 0));
    }
    method delete_2($path is copy, $fileName is copy) {
        self.getContext_0().deleteFile_1($fileName);
    }
    method getContext_0() {
        return $!jf_context;
    }
}


JR.register('org::allbinary::logic::io::FileStreamFactory', org::allbinary::logic::io::FileStreamFactory);

