# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbFileSystem;
my $jsf_AbFileSystem__instance = Any;

class org::allbinary::logic::io::file::AbFileSystem is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_AbFileSystem or org::allbinary::logic::io::file::AbFileSystem.jclinit; }

    method jclinit() {
        return if $jci_AbFileSystem;
        $jci_AbFileSystem = True;
        $jsf_AbFileSystem__instance = JR.c('org::allbinary::logic::io::file::AbFileSystem').new.jinit_AbFileSystem_0();
    }
    method jsget_instance() is rw { $jci_AbFileSystem or org::allbinary::logic::io::file::AbFileSystem.jclinit; $jsf_AbFileSystem__instance }

    method initFields_AbFileSystem() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_AbFileSystem_0() {
        self.jinit_Object_0();
        self.initFields_AbFileSystem();
        self;
    }
    method getInstance_0() {
        $jci_AbFileSystem or org::allbinary::logic::io::file::AbFileSystem.jclinit;
        return $jsf_AbFileSystem__instance;
    }
    method isDirectoryOrFile_1($path is copy) {
        my $file = JR.c('java::io::File').new.jinit_File_1($path);
        return ($file.isDirectory_0() || $file.isFile_0());
    }
    method isDirectory_1($path is copy) {
        return JR.c('java::io::File').new.jinit_File_1($path).isDirectory_0();
    }
    method getFilesAsStringArrayForPath_1($currentDirPath is copy) {
        my $file = JR.c('java::io::File').new.jinit_File_1($currentDirPath);
        if ($file.exists_0()) {
            return $file.list_0();
        } else {
            return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getArrayInstance_0();
        }
    }
    method readAsString_1($fileName is copy) {
        my $bytes = JR.newArray(1000000, 0);
        return self.readAsString_2($fileName, $bytes);
    }
    method readAsString_2($fileName is copy, $bytes is copy) {
        my $closeable = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        {
            LEAVE {
            self.close_1($closeable);; Nil; }
            my $idFile = JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1($fileName);
            $closeable = $idFile;
            my $size = $idFile.read_1($bytes);
            if (($size > 0)) {
                return JR.newString($bytes, 0, $size);
            }
            CATCH { default {
                my $jcaughtN70581 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70581, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70581;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'readAsString', $e);
                } else {
                    JR.throw($jcaughtN70581);
                }
            } }
        }
        return JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
    }
    method close_1($closeable is copy) {
        {
            if ((($closeable).defined)) {
                my $inputStream = ($closeable);
                $inputStream.close_0();
            }
            return True;
            CATCH { default {
                my $jcaughtN71036 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71036, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71036;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_CLOSE, $e);
            return False;
                } else {
                    JR.throw($jcaughtN71036);
                }
            } }
        }
    }
    method main_1($args is copy) {
        $jci_AbFileSystem or org::allbinary::logic::io::file::AbFileSystem.jclinit;
        my $isDirectory = JR.c('org::allbinary::logic::io::file::AbFileSystem').getInstance_0().isDirectory_1('c:');
        JR.c('java::lang::System').jsget_out.println_1((JR.s('isDirectory: ') ~ JR.str($isDirectory)));
    }
}


JR.register('org::allbinary::logic::io::file::AbFileSystem', org::allbinary::logic::io::file::AbFileSystem);

