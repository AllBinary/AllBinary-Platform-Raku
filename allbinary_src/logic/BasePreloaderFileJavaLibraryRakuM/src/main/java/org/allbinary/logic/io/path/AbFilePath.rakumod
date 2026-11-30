# Generated Code Do Not Modify
# package org.allbinary.logic.io.path
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::io::path::AbPath;
my $jci_AbFilePath;

class org::allbinary::logic::io::path::AbFilePath is org::allbinary::logic::io::path::AbPath {

    submethod TWEAK() { $jci_AbFilePath or org::allbinary::logic::io::path::AbFilePath.jclinit; }

    method jclinit() {
        return if $jci_AbFilePath;
        $jci_AbFilePath = True;
        org::allbinary::logic::io::path::AbPath.jclinit;
    }

    method initFields_AbFilePath() {
        self;
    }
    method jinit_AbFilePath_1($aPath is copy) {
        self.jinit_AbPath_2(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        self.initFields_AbFilePath();
        my $pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
        my $abPathUtil = JR.c('org::allbinary::logic::io::path::PathUtil').getInstance_0();
        self.jf_schema = self.getSchema_1($aPath);
        self.setName_1($pathData.getNameFromPath_1($aPath));
        self.setPath_1($abPathUtil.adjust_1(self.getPathFromPath_1($abPathUtil.removeNameFromPath_1($aPath).toString_0())));
        self;
    }
}


JR.register('org::allbinary::logic::io::path::AbFilePath', org::allbinary::logic::io::path::AbFilePath);

