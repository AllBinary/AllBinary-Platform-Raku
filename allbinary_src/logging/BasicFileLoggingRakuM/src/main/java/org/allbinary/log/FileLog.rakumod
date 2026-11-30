# Generated Code Do Not Modify
# package org.allbinary.log
use v6.d;
need JR;
need java::lang::Object;
my $jci_FileLog;
my $jsf_FileLog__stringUtil = Any;
my $jsf_FileLog__logLength = 33000000;
my $jsf_FileLog__logPath = "g:\\log\\";
my $jsf_FileLog__extension = Any;
my $jsf_FileLog__fileName = Any;
my $jsf_FileLog__backupFileName = Any;
my $jsf_FileLog__ORG_ALLBINARY = 'org.allbinary: ';
my $jsf_FileLog__firstTime = True;
my $jsf_FileLog__logFile = Any;
my $jsf_FileLog__logFileBak = Any;
my $jsf_FileLog__fileOut = Any;
my $jsf_FileLog__backupIndex = 0;

class org::allbinary::log::FileLog is java::lang::Object {

    submethod TWEAK() { $jci_FileLog or org::allbinary::log::FileLog.jclinit; }

    method jclinit() {
        return if $jci_FileLog;
        $jci_FileLog = True;
        $jsf_FileLog__stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $jsf_FileLog__extension = JR.newString('dat');
        $jsf_FileLog__fileName = JR.newString((JR.s('log.') ~ JR.s($jsf_FileLog__extension)));
        $jsf_FileLog__backupFileName = $jsf_FileLog__fileName.concat_1('.bak');
        $jsf_FileLog__logFile = JR.c('java::io::File').new.jinit_File_2($jsf_FileLog__logPath, $jsf_FileLog__fileName);
    }
    method jsget_stringUtil() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__stringUtil }
    method jsget_logLength() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__logLength }
    method jsget_logPath() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__logPath }
    method jsget_extension() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__extension }
    method jsget_fileName() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__fileName }
    method jsget_backupFileName() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__backupFileName }
    method jsget_ORG_ALLBINARY() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__ORG_ALLBINARY }
    method jsget_firstTime() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__firstTime }
    method jsget_logFile() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__logFile }
    method jsget_logFileBak() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__logFileBak }
    method jsget_fileOut() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__fileOut }
    method jsget_backupIndex() is rw { $jci_FileLog or org::allbinary::log::FileLog.jclinit; $jsf_FileLog__backupIndex }

    method initFields_FileLog() {
        self;
    }
    method jinit_FileLog_0() {
        self.jinit_Object_0();
        self.initFields_FileLog();
        self;
    }
    method createLogFile_0() {
        $jci_FileLog or org::allbinary::log::FileLog.jclinit;
        {
            $jsf_FileLog__logFile = JR.c('java::io::File').new.jinit_File_2($jsf_FileLog__logPath, $jsf_FileLog__fileName);
            if ((!$jsf_FileLog__firstTime)) {
                $jsf_FileLog__fileOut = JR.c('java::io::BufferedWriter').new.jinit_BufferedWriter_1(JR.c('java::io::FileWriter').new.jinit_FileWriter_1($jsf_FileLog__logFile));
            } else {
                $jsf_FileLog__firstTime = False;
                my $raFile = JR.c('java::io::RandomAccessFile').new.jinit_RandomAccessFile_2($jsf_FileLog__logFile, 'rw');
                $raFile.seek_1($raFile.length_0());
                $jsf_FileLog__fileOut = JR.c('java::io::BufferedWriter').new.jinit_BufferedWriter_1(JR.c('java::io::FileWriter').new.jinit_FileWriter_1($raFile.getFD_0()));
            }
            my $canWrite = $jsf_FileLog__logFile.canWrite_0();
            return $canWrite;
            CATCH { default {
                my $jcaughtN68466 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68466, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68466;
            JR.c('java::lang::System').jsget_out.println_1((JR.s('Error Creating Log: ') ~ JR.str($e)));
            return False;
                } else {
                    JR.throw($jcaughtN68466);
                }
            } }
        }
    }
    method createLogFileBackup_0() {
        $jci_FileLog or org::allbinary::log::FileLog.jclinit;
        {
            my $stringMaker = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $jsf_FileLog__logFileBak = JR.c('java::io::File').new.jinit_File_2($jsf_FileLog__logPath, $stringMaker.append_1($jsf_FileLog__backupFileName).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_PERIOD).appendint_1($jsf_FileLog__backupIndex).toString_0());
            while ($jsf_FileLog__logFileBak.isFile_0()) {
                JR.inc('INT', $jsf_FileLog__backupIndex, 1);
                $stringMaker.delete_2(0, $stringMaker.length_0());
                $jsf_FileLog__logFileBak = JR.c('java::io::File').new.jinit_File_2($jsf_FileLog__logPath, $stringMaker.append_1($jsf_FileLog__backupFileName).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_PERIOD).appendint_1($jsf_FileLog__backupIndex).toString_0());
            }
            my $line = '';
            my $tmpOut = JR.c('java::io::BufferedWriter').new.jinit_BufferedWriter_1(JR.c('java::io::FileWriter').new.jinit_FileWriter_1($jsf_FileLog__logFileBak));
            my $tmpIn = JR.c('java::io::BufferedReader').new.jinit_BufferedReader_1(JR.c('java::io::FileReader').new.jinit_FileReader_1($jsf_FileLog__logFile));
            while ($tmpIn.ready_0()) {
                $line = $tmpIn.readLine_0();
                $tmpOut.write_3($line, 0, $line.length_0());
                $tmpOut.newLine_0();
            }
            $tmpOut.flush_0();
            $tmpOut.close_0();
            $tmpIn.close_0();
            $jsf_FileLog__logFile.delete_0();
            return True;
            CATCH { default {
                my $jcaughtN69008 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69008, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69008;
            JR.c('java::lang::System').jsget_out.println_1((JR.s('Error Creating Backup: ') ~ JR.str($e)));
            return False;
                } else {
                    JR.throw($jcaughtN69008);
                }
            } }
        }
    }
    multi method put_3($specialMessage is copy where { !.defined || $_ ~~ Str }, $anyType is copy, $functionName is copy where { !.defined || $_ ~~ Str }) {
        $jci_FileLog or org::allbinary::log::FileLog.jclinit;
        return JR.c('org::allbinary::log::FileLog').put_4($specialMessage, $anyType, $functionName, Any);
    }
    multi method put_4($specialMessage is copy where { !.defined || $_ ~~ Str }, $anyType is copy, $functionName is copy where { !.defined || $_ ~~ Str }, $exception is copy where { !.defined || JR.instanceOf($_, JR.c('java::lang::Throwable')) }) {
        $jci_FileLog or org::allbinary::log::FileLog.jclinit;
        {
            if (($jsf_FileLog__firstTime == True)) {
                JR.c('org::allbinary::log::FileLog').createLogFileBackup_0();
                if ((self.createLogFile_0() == False)) {
                    return JR.newString('Log File Creation Error');
                }
            }
            my $length = $jsf_FileLog__logFile.length_0();
            if (($length > $jsf_FileLog__logLength)) {
                if (((!(self.createLogFileBackup_0())) || (self.createLogFile_0() == False))) {
                    return JR.newString('Couldn\'t Create a Backup file');
                }
            }
            my $className = JR.newString($jsf_FileLog__stringUtil.jf_NULL_STRING);
            if ((!($functionName).defined)) {
                $functionName = JR.newString($jsf_FileLog__stringUtil.jf_NULL_STRING);
            }
            if ((!($specialMessage).defined)) {
                $specialMessage = JR.newString($jsf_FileLog__stringUtil.jf_NULL_STRING);
            }
            if (((JR.getClass($anyType).getName_0()).defined)) {
                $className = JR.newString(JR.getClass($anyType).getName_0());
            }
            my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().get_4($className, $functionName, $specialMessage, $exception);
            $jsf_FileLog__fileOut.write_3($message, 0, $message.length_0());
            $jsf_FileLog__fileOut.newLine_0();
            $jsf_FileLog__fileOut.flush_0();
            return JR.newString((JR.s($jsf_FileLog__ORG_ALLBINARY) ~ JR.s($message)));
            CATCH { default {
                my $jcaughtN70113 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70113, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70113;
            return JR.newString((JR.s('Error: ') ~ JR.str($e)));
                } else {
                    JR.throw($jcaughtN70113);
                }
            } }
        }
    }
    multi method put_3($specialMessage is copy where { !.defined || $_ ~~ Str }, $className is copy where { !.defined || $_ ~~ Str }, $functionName is copy where { !.defined || $_ ~~ Str }) {
        $jci_FileLog or org::allbinary::log::FileLog.jclinit;
        return JR.c('org::allbinary::log::FileLog').put_4($specialMessage, $className, $functionName, Any);
    }
    multi method put_4($specialMessage is copy where { !.defined || $_ ~~ Str }, $className is copy where { !.defined || $_ ~~ Str }, $functionName is copy where { !.defined || $_ ~~ Str }, $exception is copy where { !.defined || JR.instanceOf($_, JR.c('java::lang::Exception')) }) {
        $jci_FileLog or org::allbinary::log::FileLog.jclinit;
        {
            if (($jsf_FileLog__firstTime == True)) {
                JR.c('org::allbinary::log::FileLog').createLogFileBackup_0();
                if ((self.createLogFile_0() == False)) {
                    return JR.newString('Log File Creation Error');
                }
            }
            my $length = $jsf_FileLog__logFile.length_0();
            if (($length > $jsf_FileLog__logLength)) {
                if (((!(self.createLogFileBackup_0())) || (self.createLogFile_0() == False))) {
                    return JR.newString('Couldn\'t Create a Backup file');
                }
            }
            if ((!($functionName).defined)) {
                $functionName = JR.newString($jsf_FileLog__stringUtil.jf_NULL_STRING);
            }
            if ((!($specialMessage).defined)) {
                $specialMessage = JR.newString($jsf_FileLog__stringUtil.jf_NULL_STRING);
            }
            my $message = JR.c('org::allbinary::logic::communication::log::LogFormatUtil').getInstance_0().get_4($className, $functionName, $specialMessage, $exception);
            $jsf_FileLog__fileOut.write_3($message, 0, $message.length_0());
            $jsf_FileLog__fileOut.newLine_0();
            $jsf_FileLog__fileOut.flush_0();
            return JR.newString((JR.s($jsf_FileLog__ORG_ALLBINARY) ~ JR.s($message)));
            CATCH { default {
                my $jcaughtN71288 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71288, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71288;
            return JR.newString((JR.s('Error: ') ~ JR.str($e)));
                } else {
                    JR.throw($jcaughtN71288);
                }
            } }
        }
    }
    method getFilePath_0() {
        $jci_FileLog or org::allbinary::log::FileLog.jclinit;
        return (JR.s($jsf_FileLog__logPath) ~ JR.s($jsf_FileLog__fileName));
    }
}


JR.register('org::allbinary::log::FileLog', org::allbinary::log::FileLog);

