# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
use v6.d;
need JR;
need java::lang::Object;
my $jci_FilePathUtil;

class org::allbinary::logic::io::file::FilePathUtil is java::lang::Object {

    submethod TWEAK() { $jci_FilePathUtil or org::allbinary::logic::io::file::FilePathUtil.jclinit; }

    method jclinit() {
        return if $jci_FilePathUtil;
        $jci_FilePathUtil = True;
    }

    method initFields_FilePathUtil() {
        self;
    }
    method jinit_FilePathUtil_0() {
        self.jinit_Object_0();
        self.initFields_FilePathUtil();
        self;
    }
    method adjust_1($path is copy) {
        $jci_FilePathUtil or org::allbinary::logic::io::file::FilePathUtil.jclinit;
        my $abPathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        my $filePathData = JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0();
        if ($stringValidationUtil.isEmpty_1($path)) {
            return $filePathData.jf_PATH_START;
        }
        $path = $path.replace_2($abPathData.jf_SEPARATORCHAR, $filePathData.jf_SEPARATORCHAR);
        return $path;
    }
}


JR.register('org::allbinary::logic::io::file::FilePathUtil', org::allbinary::logic::io::file::FilePathUtil);

