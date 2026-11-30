# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileFactory;
my $jsf_FileFactory__SINGLETON = Any;

class org::allbinary::logic::io::file::FileFactory is java::lang::Object {
    has $.jf_context is rw = Any;

    submethod TWEAK() { $jci_FileFactory or org::allbinary::logic::io::file::FileFactory.jclinit; }

    method jclinit() {
        return if $jci_FileFactory;
        $jci_FileFactory = True;
        $jsf_FileFactory__SINGLETON = JR.c('org::allbinary::logic::io::file::FileFactory').new.jinit_FileFactory_1(JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0().getContext_0());
    }
    method jsget_SINGLETON() is rw { $jci_FileFactory or org::allbinary::logic::io::file::FileFactory.jclinit; $jsf_FileFactory__SINGLETON }

    method initFields_FileFactory() {
        self;
    }
    method jinit_FileFactory_1($context is copy) {
        self.jinit_Object_0();
        self.initFields_FileFactory();
        $!jf_context = $context;
        self;
    }
    method getInstance_0() {
        $jci_FileFactory or org::allbinary::logic::io::file::FileFactory.jclinit;
        return $jsf_FileFactory__SINGLETON;
    }
    method isFile_1($path is copy) {
        {
            $!jf_context.openFileInput_1($path);
            return True;
            CATCH { default {
                my $jcaughtN68146 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68146, JR.c('java::io::FileNotFoundException'))) {
                    my $e = $jcaughtN68146;
            return False;
                } else {
                    JR.throw($jcaughtN68146);
                }
            } }
        }
    }
    method getContext_0() {
        return $!jf_context;
    }
    method getFile_1($filePath is copy) {
        return JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromRawPath_1($filePath);
    }
    method getInstance_2($file is copy, $childFilePath is copy) {
        return JR.c('org::allbinary::logic::io::file::AbFile').createAbFileWithChild_2($file, $childFilePath);
    }
}


JR.register('org::allbinary::logic::io::file::FileFactory', org::allbinary::logic::io::file::FileFactory);

