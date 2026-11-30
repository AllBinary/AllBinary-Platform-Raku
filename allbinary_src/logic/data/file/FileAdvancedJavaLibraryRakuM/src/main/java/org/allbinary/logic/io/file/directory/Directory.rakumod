# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
use v6.d;
need JR;
need java::lang::Object;
my $jci_Directory;
my $jsf_Directory__instance = Any;

class org::allbinary::logic::io::file::directory::Directory is java::lang::Object {

    submethod TWEAK() { $jci_Directory or org::allbinary::logic::io::file::directory::Directory.jclinit; }

    method jclinit() {
        return if $jci_Directory;
        $jci_Directory = True;
        $jsf_Directory__instance = JR.c('org::allbinary::logic::io::file::directory::Directory').new.jinit_Directory_0();
    }
    method jsget_instance() is rw { $jci_Directory or org::allbinary::logic::io::file::directory::Directory.jclinit; $jsf_Directory__instance }

    method initFields_Directory() {
        self;
    }
    method getInstance_0() {
        $jci_Directory or org::allbinary::logic::io::file::directory::Directory.jclinit;
        return $jsf_Directory__instance;
    }
    method jinit_Directory_0() {
        self.jinit_Object_0();
        self.initFields_Directory();
        self;
    }
    multi method create_1($directoryAbPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        return self.create_1($directoryAbPath.toFileSystemString_0());
    }
    multi method remove_1($existingDirectoryAbPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        self.remove_1($existingDirectoryAbPath.toFileSystemString_0());
    }
    multi method create_1($directory is copy where { !.defined || $_ ~~ Str }) {
        {
            my $directoryFile = JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().getInstance_1($directory);
            if ((!$directoryFile.isDirectory_0())) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Creating Directories: ') ~ JR.s($directory)), self, 'create');
                if ((!$directoryFile.mkdirs_0())) {
                    return False;
                }
            }
            return True;
            CATCH { default {
                my $jcaughtN68648 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68648, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68648;
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').putOE_4((JR.s('Error Creating Directories: ') ~ JR.s($directory)), self, 'create', $e);
            return False;
                } else {
                    JR.throw($jcaughtN68648);
                }
            } }
        }
    }
    multi method remove_1($existingDirectory is copy where { !.defined || $_ ~~ Str }) {
        my $existingDirectoryFile = JR.c('org::allbinary::logic::io::file::FileFactory').getInstance_0().getInstance_1($existingDirectory);
        if ($existingDirectoryFile.isDirectory_0()) {
            if (($existingDirectoryFile.list_0().elems > 0)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s((JR.s('Did not remove category: ') ~ JR.s($existingDirectory))) ~ JR.s(' because files exist'))));
            } elsif ($existingDirectoryFile.delete_0()) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3((JR.s('Successfully Removed: ') ~ JR.s($existingDirectory)), 'Directory', 'remove');
            }
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Category Directory Is Missing:') ~ JR.s($existingDirectory))));
        }
    }
    multi method search_2($fileFilter is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::FileFilter')) }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        return self.search_3($fileFilter, $file, False);
    }
    multi method search_3($fileFilter is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::FileFilter')) }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, Bool $isRecursiveSearch is copy) {
        my $fileList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $recursiveFileList = Any;
        if ($file.isDirectory_0()) {
            my $fileArray = $file.listFilesFileFilter_1($fileFilter);
            if ((!($fileArray).defined)) {
                return $fileList;
            }
            my $files = JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFiles_1($fileArray);
            if ((!($files).defined)) {
                return $fileList;
            }
            my $size = $files.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $fileList.add_1($files[$index]);
                if ($isRecursiveSearch) {
                    $recursiveFileList = self.search_3($fileFilter, $files[$index], $isRecursiveSearch);
                    $fileList.addAllList_1($recursiveFileList);
                }
            }
            }
        }
        return $fileList;
    }
    method search_1($file is copy) {
        return self.search_2($file, False);
    }
    multi method search_2($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, Bool $isRecursiveSearch is copy) {
        my $fileList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $recursiveFileList = Any;
        if ($file.isDirectory_0()) {
            my $fileArray = $file.listFiles_0();
            if ((!($fileArray).defined)) {
                return $fileList;
            }
            my $files = JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFiles_1($fileArray);
            if ((!($files).defined)) {
                return $fileList;
            }
            {
                my $index = 0;
                loop (; ($index < $files.elems); JR.inc('INT', $index, 1)) {
                $fileList.add_1($files[$index]);
                if ($isRecursiveSearch) {
                    $recursiveFileList = self.search_2($files[$index], $isRecursiveSearch);
                    $fileList.addAllList_1($recursiveFileList);
                }
            }
            }
        }
        return $fileList;
    }
    multi method search_2($searchValue is copy where { !.defined || $_ ~~ Str }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        return self.search_3($searchValue, $file, False);
    }
    multi method search_3($searchValue is copy where { !.defined || $_ ~~ Str }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, Bool $isRecursiveSearch is copy) {
        my $fileList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $recursiveFileList = Any;
        if ($file.isDirectory_0()) {
            my $fileArray = $file.listFiles_0();
            if ((!($fileArray).defined)) {
                return $fileList;
            }
            my $files = JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFiles_1($fileArray);
            if ((!($files).defined)) {
                return $fileList;
            }
            {
                my $index = 0;
                loop (; ($index < $files.elems); JR.inc('INT', $index, 1)) {
                if (($files[$index].getPath_0().indexOf_1($searchValue) >= 0)) {
                    $fileList.add_1($files[$index]);
                }
                if ($isRecursiveSearch) {
                    $recursiveFileList = self.search_3($searchValue, $files[$index], $isRecursiveSearch);
                    $fileList.addAllList_1($recursiveFileList);
                }
            }
            }
        }
        return $fileList;
    }
    multi method search_2(Int $level is copy, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        return self.search_3($level, $file, False);
    }
    multi method search_3(Int $level is copy, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, Bool $isRecursiveSearch is copy) {
        my $fileList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $recursiveFileList = Any;
        if ($file.isDirectory_0()) {
            my $fileArray = $file.listFiles_0();
            if ((!($fileArray).defined)) {
                return $fileList;
            }
            my $files = JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFiles_1($fileArray);
            if ((!($files).defined)) {
                return $fileList;
            }
            {
                my $index = 0;
                loop (; ($index < $files.elems); JR.inc('INT', $index, 1)) {
                $fileList.add_1($files[$index]);
                if (($level <= 0)) {
                    return $fileList;
                }
                $recursiveFileList = self.search_3(JR.i32($level - 1), $files[$index], $isRecursiveSearch);
                $fileList.addAllList_1($recursiveFileList);
            }
            }
        }
        return $fileList;
    }
}


JR.register('org::allbinary::logic::io::file::directory::Directory', org::allbinary::logic::io::file::directory::Directory);

