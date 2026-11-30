# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
use v6.d;
need JR;
need java::lang::Object;
my $jci_HttpFilePermissionsUtil;
my $jsf_HttpFilePermissionsUtil__instance = Any;

class org::allbinary::logic::communication::http::file::upload::HttpFilePermissionsUtil is java::lang::Object {

    submethod TWEAK() { $jci_HttpFilePermissionsUtil or org::allbinary::logic::communication::http::file::upload::HttpFilePermissionsUtil.jclinit; }

    method jclinit() {
        return if $jci_HttpFilePermissionsUtil;
        $jci_HttpFilePermissionsUtil = True;
        $jsf_HttpFilePermissionsUtil__instance = JR.c('org::allbinary::logic::communication::http::file::upload::HttpFilePermissionsUtil').new.jinit_HttpFilePermissionsUtil_0();
    }
    method jsget_instance() is rw { $jci_HttpFilePermissionsUtil or org::allbinary::logic::communication::http::file::upload::HttpFilePermissionsUtil.jclinit; $jsf_HttpFilePermissionsUtil__instance }

    method initFields_HttpFilePermissionsUtil() {
        self;
    }

    method jinit_HttpFilePermissionsUtil_0() {
        self.jinit_Object_0();
        self.initFields_HttpFilePermissionsUtil();
        self;
    }
    method getInstance_0() {
        $jci_HttpFilePermissionsUtil or org::allbinary::logic::communication::http::file::upload::HttpFilePermissionsUtil.jclinit;
        return $jsf_HttpFilePermissionsUtil__instance;
    }
    method create_1($path is copy) {
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($path);
        if ((!$file.isFile_0())) {
            $file.createNewFile_0();
        }
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::HttpFilePermissionsUtil', org::allbinary::logic::communication::http::file::upload::HttpFilePermissionsUtil);

