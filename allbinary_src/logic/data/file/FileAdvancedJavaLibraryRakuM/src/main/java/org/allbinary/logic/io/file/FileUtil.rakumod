# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileUtil;
my $jsf_FileUtil__instance = Any;

class org::allbinary::logic::io::file::FileUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_directory is rw = Any;
    has $.jf_logConfigTypeFactory is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_streamUtil is rw = Any;
    has $.jf_WRITE_LABEL is rw = Any;
    has $.jf_DATA_LABEL is rw = Any;
    has $.jf_WRITE_METHOD is rw = Any;

    submethod TWEAK() { $jci_FileUtil or org::allbinary::logic::io::file::FileUtil.jclinit; }

    method jclinit() {
        return if $jci_FileUtil;
        $jci_FileUtil = True;
        $jsf_FileUtil__instance = JR.c('org::allbinary::logic::io::file::FileUtil').new.jinit_FileUtil_0();
    }
    method jsget_instance() is rw { $jci_FileUtil or org::allbinary::logic::io::file::FileUtil.jclinit; $jsf_FileUtil__instance }

    method initFields_FileUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        $!jf_logConfigTypeFactory = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_streamUtil = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0();
        $!jf_WRITE_LABEL = 'Write file: ';
        $!jf_DATA_LABEL = ' data: ';
        $!jf_WRITE_METHOD = 'write';
        self;
    }
    method getInstance_0() {
        $jci_FileUtil or org::allbinary::logic::io::file::FileUtil.jclinit;
        return $jsf_FileUtil__instance;
    }
    method jinit_FileUtil_0() {
        self.jinit_Object_0();
        self.initFields_FileUtil();
        self;
    }
    multi method write_2($inputStream is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::InputStream')) }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }) {
        my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($file);
        self.write_2($inputStream, $dataOutputStream);
    }
    multi method write_2($inputStream is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::InputStream')) }, $dataOutputStream is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::AbDataOutputStream')) }) {
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataOutputStream);; Nil; }
            $dataOutputStream = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().get_3($inputStream, $dataOutputStream, JR.newArray(16384, 0));
            $dataOutputStream.flush_0();
        }
    }
    method write_3($inputStream is copy, $dataOutputStream is copy, $buffer is copy) {
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataOutputStream);; Nil; }
            $dataOutputStream = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().get_3($inputStream, $dataOutputStream, $buffer);
            $dataOutputStream.flush_0();
        }
    }
    multi method copy_2($dataInputStream is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::AbFileInputStream')) }, $dataOutputStream is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::AbDataOutputStream')) }) {
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataOutputStream);
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataInputStream);; Nil; }
            $dataOutputStream = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().get_3($dataInputStream, $dataOutputStream, JR.newArray(16384, 0));
            $dataOutputStream.flush_0();
        }
    }
    method fixPath_4($file is copy, $path is copy, $realPath is copy, $cloud is copy) {
        my $beginIndex = JR.i32($file.getPath_0().indexOf_1($cloud) + $cloud.length_0());
        my $endIndex = $file.getPath_0().indexOf_1($file.getName_0());
        my $fixedPathString = (JR.s($realPath.toFileSystemString_0()) ~ JR.s($file.getPath_0().substring_2($beginIndex, $endIndex)));
        my $fixedPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($fixedPathString, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_directory.create_1($fixedPath);
        my $string = $fixedPath.toFileSystemString_0();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
            $!jf_logUtil.putF_3($string, self, 'fixPath');
        }
        my $outPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($string, $file.getName_0());
        return $outPath;
    }
    multi method copyToCloud_4($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, $path is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }, $realPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }, $cloud is copy where { !.defined || $_ ~~ Str }) {
        self.copyToCloud_6($file, $path, $realPath, $cloud, False, False);
    }
    method copyToCloud_6($file is copy, $path is copy, $realPath is copy, $cloud is copy, $overwriteNewer is copy, $overwriteAll is copy) {
        {
            my $outPath = self.fixPath_4($file, $path, $realPath, $cloud);
            my $outFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($outPath);
            if ((!self.copyPrepare_4($file, $outFile, $overwriteNewer, $overwriteAll))) {
                return;
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('Out File: ');
                    $stringBuffer.append_1($outFile.getPath_0());
                    $stringBuffer.append_1(' In File: ');
                    $stringBuffer.append_1($file.getPath_0());
                    $stringBuffer.append_1(' to cloud.');
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyToCloud');
                }
            }
            my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($outFile);
            my $fileInputStream = JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1($file);
            self.copy_2($fileInputStream, $dataOutputStream);
            CATCH { default {
                my $jcaughtN74916 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74916, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74916;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILEERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Error Copying File File: ');
                $stringBuffer.append_1($file.toString_0());
                $stringBuffer.append_1(' to cloud.');
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self.getInstance_0(), 'copyToCloud', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN74916);
                }
            } }
        }
    }
    method copyToCloud_2($file is copy, $outFile is copy) {
        self.copyToCloud_4($file, $outFile, False, False);
    }
    multi method copyToCloud_4($file is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, $outFile is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, Bool $overwriteNewer is copy, Bool $overwriteAll is copy) {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ((!self.copyPrepare_4($file, $outFile, $overwriteNewer, $overwriteAll))) {
                return;
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1('Out File: ');
                    $stringBuffer.append_1($outFile.getPath_0());
                    $stringBuffer.append_1(' In File: ');
                    $stringBuffer.append_1($file.getPath_0());
                    $stringBuffer.append_1(' to cloud.');
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyToCloud');
                }
            }
            my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($outFile);
            my $fileInputStream = JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1($file);
            self.copy_2($fileInputStream, $dataOutputStream);
            CATCH { default {
                my $jcaughtN76131 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76131, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76131;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILEERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Error Copying File File: ');
                $stringBuffer.append_1($file.toString_0());
                $stringBuffer.append_1(' to cloud.');
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self.getInstance_0(), 'copyToCloud', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN76131);
                }
            } }
        }
    }
    method copyPrepare_4($fromFile is copy, $toFile is copy, $overwriteNewer is copy, $overwriteAll is copy) {
        if ($toFile.exists_0()) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            if ($overwriteAll) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1('Overwriting File: ');
                    $stringBuffer.append_1($toFile.getPath_0());
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyFile');
                }
                $toFile.delete_0();
                $toFile.createNewFile_0();
            } elsif ((($toFile.lastModified_0() < $fromFile.lastModified_0()) && $overwriteNewer)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1('Newer by: ');
                    $stringBuffer.appendlong_1(JR.i64($fromFile.lastModified_0() - $toFile.lastModified_0()));
                    $stringBuffer.append_1('ms ');
                    $stringBuffer.append_1('Copying File: ');
                    $stringBuffer.append_1($toFile.getPath_0());
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyFile');
                }
                $toFile.delete_0();
                $toFile.createNewFile_0();
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1('File Already Exists');
                    if ($overwriteNewer) {
                        $stringBuffer.append_1(' And Is Not Older');
                    } else {
                        $stringBuffer.append_1(' And Not A In Overwrite Mode');
                    }
                    $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP);
                    $stringBuffer.append_1($toFile.getPath_0());
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyFile');
                }
                return False;
            }
        } else {
            $toFile.createNewFile_0();
        }
        return True;
    }
    method copyFile_2($fromFile is copy, $toFile is copy) {
        self.copyFile_4($fromFile, $toFile, False, False);
    }
    method copyFile_4($fromFile is copy, $toFile is copy, $overwriteNewer is copy, $overwriteAll is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Copying ');
                $stringBuffer.appendlong_1($fromFile.length_0());
                $stringBuffer.append_1(' bytes from File: ');
                $stringBuffer.append_1($fromFile.getPath_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($toFile.getPath_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyFile');
            }
            if ((!self.copyPrepare_4($fromFile, $toFile, $overwriteNewer, $overwriteAll))) {
                return;
            }
            my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($toFile);
            my $fileInputStream = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($fromFile);
            self.copy_2($fileInputStream, $dataOutputStream);
            CATCH { default {
                my $jcaughtN78517 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78517, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78517;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILEERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Error Copying File fromFile: ');
                $stringBuffer.append_1($fromFile.toString_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($toFile.toString_0());
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self.getInstance_0(), 'copyFile', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN78517);
                }
            } }
        }
    }
    method getNewDirectory_1($fromFile is copy) {
        $jci_FileUtil or org::allbinary::logic::io::file::FileUtil.jclinit;
        my $newDirectory = $fromFile.getPath_0();
        my $separatorChar = JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0().jf_PATH_START;
        if (JR.c('org::allbinary::logic::io::AbIOSystem').getInstance_0().isType_1('com.vobject.appengine.java.io')) {
            $separatorChar = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR;
        }
        my $lastIndex = $newDirectory.lastIndexOf_1($separatorChar);
        if (($lastIndex >= $newDirectory.length_0())) {
            $newDirectory = $newDirectory.substring_2(0, JR.i32($newDirectory.length_0() - 1));
            $lastIndex = $newDirectory.lastIndexOf_1($separatorChar);
        }
        return $newDirectory.substring_2($lastIndex, $newDirectory.length_0());
    }
    method copyDirectoryPortion_6($fromDirectoryAbPath is copy, $toDirectoryAbPath is copy, $overwriteNewer is copy, $overwriteAll is copy, $current is copy, $total is copy) {
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($fromDirectoryAbPath);
        if ((!$file.isDirectory_0())) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Not a directory: ') ~ JR.s($file.getPath_0()))));
        }
        my $fileList = $!jf_directory.search_2($file, True);
        my $size = $fileList.size_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Searched: ');
        $stringBuffer.append_1($file.getPath_0());
        $stringBuffer.append_1(' Total: ');
        $stringBuffer.appendint_1($size);
        my $portion = JR.i32(JR.idiv($size, $total) + 1);
        my $start = JR.i32($portion * $current);
        my $end = JR.i32($start + $portion);
        if (($end > $size)) {
            $end = $size;
        }
        $stringBuffer.append_1(' Section: ');
        $stringBuffer.appendint_1($start);
        $stringBuffer.append_1(' - ');
        $stringBuffer.appendint_1($end);
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copySomeFilesToDirectory()');
        }
        my $nextFile = Any;
        {
            my $index = $start;
            loop (; ($index < $end); JR.inc('INT', $index, 1)) {
            $nextFile = $fileList.get_1($index);
            if ($nextFile.isDirectory_0()) {
            } else {
                my $path = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($nextFile.getPath_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING).getPath_0();
                my $beginIndex = $fromDirectoryAbPath.getPath_0().length_0();
                if (($path.indexOf_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) < 0)) {
                    $beginIndex = JR.i32($beginIndex - JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING).getPath_0().length_0());
                }
                my $newPath = (JR.s($toDirectoryAbPath.toFileSystemString_0()) ~ JR.s($path.substring_1($beginIndex)));
                my $toFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($newPath, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING));
                self.copyFile_4($nextFile, $toFile, $overwriteNewer, $overwriteAll);
            }
        }
        }
    }
    method copyDirectory_2($fromFile is copy, $to is copy) {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Copying Directory from: ');
                $stringBuffer.append_1($fromFile.getPath_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($to.getPath_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyDirectory');
            }
            my $newDirectory = JR.c('org::allbinary::logic::io::file::FileUtil').getNewDirectory_1($fromFile);
            my $newDirectoryAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s((JR.s($to.getPath_0()) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR))) ~ JR.s($newDirectory)), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            if ((!$!jf_directory.create_1($newDirectoryAbPath))) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Failed to create directory: ') ~ JR.str($newDirectoryAbPath))));
            }
            my $fileArray = JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFiles_1($fromFile.listFiles_0());
            my $size = $fileArray.elems;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Copying ');
                $stringBuffer.appendint_1($size);
                $stringBuffer.append_1(' files from: ');
                $stringBuffer.append_1($fromFile.getPath_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($to.getPath_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'copyDirectory');
            }
            my $file = Any;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $file = $fileArray[$index];
                if ($file.isFile_0()) {
                    self.copyFile_2($file, JR.c('org::allbinary::logic::io::file::AbFile').createAbFilePathAndName_2($newDirectoryAbPath.toString_0(), $file.getName_0()));
                } elsif ($file.isDirectory_0()) {
                    self.copyDirectory_2($file, JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($newDirectoryAbPath));
                } else {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('File Copy Error'));
                }
            }
            }
            CATCH { default {
                my $jcaughtN81751 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81751, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81751;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILEERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Error Copying Directory fromFile: ');
                $stringBuffer.append_1($fromFile.toString_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($to.toString_0());
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self.getInstance_0(), 'copyDirectory', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN81751);
                }
            } }
        }
    }
    multi method copy_2($fromAbPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }, $to is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }) {
        my $COPY = 'copy';
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Copying AbPaths from: ');
                $stringBuffer.append_1($fromAbPath.toString_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($to.toString_0());
                $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), $COPY);
            }
            if ((!($fromAbPath).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Cannot Copy From A Null Location'));
            }
            if ((!($to).defined)) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Cannot Copy To A Null Location'));
            }
            my $fromLocationFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($fromAbPath);
            my $toLocationFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($to);
            if ($fromLocationFile.isFile_0()) {
                if ($toLocationFile.isDirectory_0()) {
                    my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileWithChild_2($toLocationFile, $fromLocationFile.getName_0());
                    self.copyFile_2($fromLocationFile, $file);
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1('Copied file=');
                        $stringBuffer.append_1($fromLocationFile.getName_0());
                        $stringBuffer.append_1(' from: ');
                        $stringBuffer.append_1($fromLocationFile.getPath_0());
                        $stringBuffer.append_1(' to: ');
                        $stringBuffer.append_1($toLocationFile.getPath_0());
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), $COPY);
                    }
                } else {
                    self.copyFile_2($fromLocationFile, $toLocationFile);
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                        $stringBuffer.append_1('Copied file with new name ');
                        $stringBuffer.append_1(' from: ');
                        $stringBuffer.append_1($fromLocationFile.getPath_0());
                        $stringBuffer.append_1(' to: ');
                        $stringBuffer.append_1($toLocationFile.getPath_0());
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), $COPY);
                    }
                }
            } elsif (($fromLocationFile.isDirectory_0() && $toLocationFile.isDirectory_0())) {
                if ((JR.same($fromAbPath.toFileSystemString_0().charAt_1(JR.i32($fromAbPath.toFileSystemString_0().length_0() - 1)), JR.c('java::io::File').jsget_separatorChar))) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                        $!jf_logUtil.putF_3('Copying subdirectories', self.getInstance_0(), $COPY);
                    }
                    my $fileArray = JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFiles_1($fromLocationFile.listFiles_0());
                    {
                        my $index = 0;
                        loop (; ($index < $fileArray.elems); JR.inc('INT', $index, 1)) {
                        my $file = $fileArray[$index];
                        if ($file.isFile_0()) {
                            my $aFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileWithChild_2($toLocationFile, $file.getName_0());
                            self.copyFile_2($file, $aFile);
                        } elsif ($file.isDirectory_0()) {
                            self.copyDirectory_2($file, $toLocationFile);
                        } else {
                            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('File Copy Error'));
                        }
                    }
                    }
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                        $!jf_logUtil.putF_3('Copied subdirectories', self.getInstance_0(), $COPY);
                    }
                } else {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                        $!jf_logUtil.putF_3('Copyinhg directory', self.getInstance_0(), $COPY);
                    }
                    self.copyDirectory_2($fromLocationFile, $toLocationFile);
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILE)) {
                        $!jf_logUtil.putF_3('Copied directory', self.getInstance_0(), $COPY);
                    }
                }
            }
            return True;
            CATCH { default {
                my $jcaughtN83621 = JR.caught($_);
                if (JR.instanceOf($jcaughtN83621, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN83621;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1($!jf_logConfigTypeFactory.jf_FILEERROR)) {
                my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $stringBuffer.append_1('Error Copying fromAbPath: ');
                $stringBuffer.append_1($fromAbPath.toString_0());
                $stringBuffer.append_1(' to: ');
                $stringBuffer.append_1($to.toString_0());
                $!jf_logUtil.put_4($stringBuffer.toString_0(), self.getInstance_0(), $COPY, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN83621);
                }
            } }
        }
    }
    method shouldSkip_2($file is copy, $skipFiles is copy) {
        my $size = $skipFiles.elems;
        my $skipFile = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $skipFile = $skipFiles[$index];
            if (($file.getPath_0().compareTo_1($skipFile) == 0)) {
                return True;
            }
        }
        }
        return False;
    }
    multi method write_2($filePath is copy where { !.defined || $_ ~~ Str }, $string is copy where { !.defined || $_ ~~ Str }) {
        my $dataOutputStream = Any;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($dataOutputStream);; Nil; }
            JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_WRITE_LABEL).append_1($filePath).append_1($!jf_DATA_LABEL).append_1($string).toString_0(), self, $!jf_WRITE_METHOD);
            my $fileInputStreamFactory = JR.c('org::allbinary::logic::io::FileStreamFactory').getInstance_0();
            my $fileOutputStream = $fileInputStreamFactory.getFileOutputStreamInstance_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $filePath);
            $dataOutputStream = JR.c('org::allbinary::logic::io::AbDataOutputStream').new.jinit_AbDataOutputStream_1($fileOutputStream);
            $dataOutputStream.write_3($string.getBytes_0(), 0, $string.length_0());
            $dataOutputStream.flush_0();
        }
    }
    method loadFileAsList_3($file is copy, $max is copy, $byteArray1 is copy) {
        return JR.c('org::allbinary::logic::io::file::FileUtil2').getInstance_0().loadFileAsList_3($file, $max, $byteArray1);
    }
}


JR.register('org::allbinary::logic::io::file::FileUtil', org::allbinary::logic::io::file::FileUtil);

