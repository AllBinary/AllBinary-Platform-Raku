# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.zip
use v6.d;
need JR;
need java::lang::Object;
my $jci_ZipFileUtil;
my $jsf_ZipFileUtil__instance = Any;

class org::allbinary::logic::io::file::zip::ZipFileUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_ZipFileUtil or org::allbinary::logic::io::file::zip::ZipFileUtil.jclinit; }

    method jclinit() {
        return if $jci_ZipFileUtil;
        $jci_ZipFileUtil = True;
        $jsf_ZipFileUtil__instance = JR.c('org::allbinary::logic::io::file::zip::ZipFileUtil').new.jinit_ZipFileUtil_0();
    }
    method jsget_instance() is rw { $jci_ZipFileUtil or org::allbinary::logic::io::file::zip::ZipFileUtil.jclinit; $jsf_ZipFileUtil__instance }

    method initFields_ZipFileUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_ZipFileUtil_0() {
        self.jinit_Object_0();
        self.initFields_ZipFileUtil();
        self;
    }
    method getInstance_0() {
        $jci_ZipFileUtil or org::allbinary::logic::io::file::zip::ZipFileUtil.jclinit;
        return $jsf_ZipFileUtil__instance;
    }
    method create_2($outFilename is copy, $fileBasicArrayList is copy) {
        {
            my $zipFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($outFilename);
            if ($zipFile.exists_0()) {
                $zipFile.delete_0();
            }
            $zipFile.createNewFile_0();
            my $outputStream = JR.c('java::util::zip::ZipOutputStream').new.jinit_ZipOutputStream_1(JR.c('org::allbinary::logic::io::AbFileOutputStream').createFromAbFile_1($zipFile));
            my $streamUtil = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $byteArray = JR.newArray(16384, 0);
            my $fileInputStream = Any;
            my $size = $fileBasicArrayList.size_0();
            my $current = 0;
            {
                my $i = 0;
                loop (; ($i < $size); JR.inc('INT', $i, 1)) {
                my $file = $fileBasicArrayList.get_1($i);
                if ($file.isDirectory_0()) {
                } elsif ($file.isFile_0()) {
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.appendint_1($current);
                    $stringBuffer.append_1(' Creating Zip File Entry: ');
                    $stringBuffer.append_1($file.getPath_0());
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'create()');
                    {
                        $fileInputStream = JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($file);
                        $outputStream.putNextEntry_1(JR.c('java::util::zip::ZipEntry').new.jinit_ZipEntry_1($file.getPath_0()));
                        $streamUtil.get_3($fileInputStream, $outputStream, $byteArray);
                        $outputStream.closeEntry_0();
                        $streamUtil.close_1($fileInputStream);
                        CATCH { default {
                            my $jcaughtN72774 = JR.caught($_);
                            if (JR.instanceOf($jcaughtN72774, JR.c('java::lang::Exception'))) {
                                my $e = $jcaughtN72774;
                        $!jf_logUtil.putF_3((JR.s('Skipping File (Probably Local): ') ~ JR.s($file.getPath_0())), self, 'create()');
                            } else {
                                JR.throw($jcaughtN72774);
                            }
                        } }
                    }
                }
                JR.inc('INT', $current, 1);
            }
            }
            $streamUtil.close_1($outputStream);
            CATCH { default {
                my $jcaughtN72006 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72006, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72006;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'create', $e);
                } else {
                    JR.throw($jcaughtN72006);
                }
            } }
        }
    }
    method unzip_3($path is copy, $zipFile is copy, $fileName is copy) {
        my $buffer = JR.newArray(16384, 0);
        my $inputStream = Any;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($inputStream);; Nil; }
            $inputStream = JR.c('java::util::zip::ZipInputStream').new.jinit_ZipInputStream_1(JR.c('org::allbinary::logic::io::AbFileInputStream').createFromAbFile_1($zipFile));
            my $zipEntry = Any;
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            my $fileUtil = JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0();
            while ((((($zipEntry = $inputStream.getNextEntry_0()))).defined)) {
                my $entryName = $zipEntry.getName_0();
                if ($zipEntry.isDirectory_0()) {
                } else {
                    my $entryFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1((JR.s($path) ~ JR.s($entryName)));
                    $stringBuffer.delete_2(0, $stringBuffer.length_0());
                    $stringBuffer.append_1('ZipEntry Name: ');
                    $stringBuffer.append_1($entryName);
                    $stringBuffer.append_1(' isFile: ');
                    $stringBuffer.appendboolean_1($entryFile.isFile_0());
                    $stringBuffer.append_1(' isDirectory: ');
                    $stringBuffer.appendboolean_1($entryFile.isDirectory_0());
                    $stringBuffer.append_1(' getParent: ');
                    $stringBuffer.append_1($entryFile.getParent_0());
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'unzip');
                    my $dataOutputStream = JR.c('org::allbinary::logic::io::DataOutputStreamFactory').getInstance_0().getInstanceForAbFile_1($entryFile);
                    $fileUtil.write_3($inputStream, $dataOutputStream, $buffer);
                }
                $inputStream.closeEntry_0();
            }
        }
    }
}


JR.register('org::allbinary::logic::io::file::zip::ZipFileUtil', org::allbinary::logic::io::file::zip::ZipFileUtil);

