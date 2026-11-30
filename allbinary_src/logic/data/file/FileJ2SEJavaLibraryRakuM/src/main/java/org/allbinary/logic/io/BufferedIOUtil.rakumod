# Generated Code Do Not Modify
# package org.allbinary.logic.io
use v6.d;
need JR;
need java::lang::Object;
my $jci_BufferedIOUtil;

class org::allbinary::logic::io::BufferedIOUtil is java::lang::Object {

    submethod TWEAK() { $jci_BufferedIOUtil or org::allbinary::logic::io::BufferedIOUtil.jclinit; }

    method jclinit() {
        return if $jci_BufferedIOUtil;
        $jci_BufferedIOUtil = True;
    }

    method initFields_BufferedIOUtil() {
        self;
    }

    method jinit_BufferedIOUtil_0() {
        self.jinit_Object_0();
        self.initFields_BufferedIOUtil();
        self;
    }
    method copy_2($backupFile is copy, $backupFileBak is copy) {
        $jci_BufferedIOUtil or org::allbinary::logic::io::BufferedIOUtil.jclinit;
        my $line = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        my $tmpOut = JR.c('java::io::BufferedWriter').new.jinit_BufferedWriter_1(JR.c('java::io::FileWriter').new.jinit_FileWriter_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($backupFileBak)));
        my $tmpIn = JR.c('java::io::BufferedReader').new.jinit_BufferedReader_1(JR.c('java::io::FileReader').new.jinit_FileReader_1(JR.c('org::allbinary::logic::io::file::AbFileNativeUtil').get_1($backupFile)));
        while ($tmpIn.ready_0()) {
            $line = $tmpIn.readLine_0();
            $tmpOut.write_3($line, 0, $line.length_0());
            $tmpOut.newLine_0();
        }
        $tmpOut.flush_0();
    }
}


JR.register('org::allbinary::logic::io::BufferedIOUtil', org::allbinary::logic::io::BufferedIOUtil);

