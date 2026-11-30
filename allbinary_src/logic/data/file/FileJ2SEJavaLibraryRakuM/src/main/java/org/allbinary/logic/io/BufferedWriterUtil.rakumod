# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_BufferedWriterUtil;
my $jsf_BufferedWriterUtil__instance = Any;

class org::allbinary::logic::io::BufferedWriterUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_commonLabels is rw = Any;
    has $.jf_REMOVING_OLD is rw = Any;

    submethod TWEAK() { $jci_BufferedWriterUtil or org::allbinary::logic::io::BufferedWriterUtil.jclinit; }

    method jclinit() {
        return if $jci_BufferedWriterUtil;
        $jci_BufferedWriterUtil = True;
        $jsf_BufferedWriterUtil__instance = JR.c('org::allbinary::logic::io::BufferedWriterUtil').new.jinit_BufferedWriterUtil_0();
    }
    method jsget_instance() is rw { $jci_BufferedWriterUtil or org::allbinary::logic::io::BufferedWriterUtil.jclinit; $jsf_BufferedWriterUtil__instance }

    method initFields_BufferedWriterUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_commonLabels = JR.c('org::allbinary::string::CommonLabels').getInstance_0();
        $!jf_REMOVING_OLD = 'Remove old for overwriting: ';
        self;
    }

    method jinit_BufferedWriterUtil_0() {
        self.jinit_Object_0();
        self.initFields_BufferedWriterUtil();
        self;
    }
    method getInstance_0() {
        $jci_BufferedWriterUtil or org::allbinary::logic::io::BufferedWriterUtil.jclinit;
        return $jsf_BufferedWriterUtil__instance;
    }
    multi method overwrite_2($path is copy where { !.defined || $_ ~~ Str }, $data is copy where { !.defined || $_ ~~ Str }) {
        my $abFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($path);
        if ($abFile.exists_0()) {
            $!jf_logUtil.putF_3((JR.s($!jf_REMOVING_OLD) ~ JR.s($path)), self, $!jf_commonStrings.jf_CREATE);
            $abFile.delete_0();
        } else {
            my $name = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().removeNameFromPath_1($path);
            my $abFileDirectory = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($name);
            if ($abFileDirectory.exists_0()) {
            } else {
                my $stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $!jf_logUtil.putF_3($stringBuilder.append_1($!jf_commonStrings.jf_CREATE).append_1($!jf_commonLabels.jf_COLON_SEP).append_1($name).toString_0(), self, $!jf_commonStrings.jf_CREATE);
                my $result = $abFileDirectory.mkdirs_0();
                $stringBuilder.delete_2(0, $stringBuilder.length_0());
                $!jf_logUtil.putF_3($stringBuilder.append_1($!jf_commonLabels.jf_RESULT_).appendboolean_1($result).toString_0(), self, $!jf_commonStrings.jf_CREATE);
            }
        }
        self.write_2($abFile, $data);
    }
    multi method overwrite_2($abFile is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::file::AbFile')) }, $data is copy where { !.defined || $_ ~~ Str }) {
        if ($abFile.exists_0()) {
            $!jf_logUtil.putF_3((JR.s($!jf_REMOVING_OLD) ~ JR.s($abFile.getPath_0())), self, $!jf_commonStrings.jf_CREATE);
            $abFile.delete_0();
        } else {
            my $name = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().removeNameFromPath_1($abFile.getAbsolutePath_0());
            my $abFileDirectory = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($name);
            if ($abFileDirectory.exists_0()) {
            } else {
                my $stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                $!jf_logUtil.putF_3($stringBuilder.append_1($!jf_commonStrings.jf_CREATE).append_1($!jf_commonLabels.jf_COLON_SEP).append_1($name).toString_0(), self, $!jf_commonStrings.jf_CREATE);
                my $result = $abFileDirectory.mkdirs_0();
                $stringBuilder.delete_2(0, $stringBuilder.length_0());
                $!jf_logUtil.putF_3($stringBuilder.append_1($!jf_commonLabels.jf_RESULT_).appendboolean_1($result).toString_0(), self, $!jf_commonStrings.jf_CREATE);
            }
        }
        self.write_2($abFile, $data);
    }
    method write_2($abFile is copy, $data is copy) {
        my $fileOut = JR.c('java::io::BufferedWriter').new.jinit_BufferedWriter_1(JR.c('java::io::FileWriter').new.jinit_FileWriter_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($abFile)));
        $fileOut.write_3($data, 0, $data.length_0());
        $fileOut.newLine_0();
        $fileOut.flush_0();
    }
}


JR.register('org::allbinary::logic::io::BufferedWriterUtil', org::allbinary::logic::io::BufferedWriterUtil);

