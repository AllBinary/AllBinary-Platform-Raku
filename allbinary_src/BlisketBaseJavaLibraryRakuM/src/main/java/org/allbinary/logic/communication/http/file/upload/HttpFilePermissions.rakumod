# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
use v6.d;
need JR;
need java::lang::Object;
my $jci_HttpFilePermissions;

class org::allbinary::logic::communication::http::file::upload::HttpFilePermissions is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_file is rw = Any;
    has $.jf_userRoles is rw = Any;

    submethod TWEAK() { $jci_HttpFilePermissions or org::allbinary::logic::communication::http::file::upload::HttpFilePermissions.jclinit; }

    method jclinit() {
        return if $jci_HttpFilePermissions;
        $jci_HttpFilePermissions = True;
    }

    method initFields_HttpFilePermissions() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_userRoles = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_HttpFilePermissions_1($fullPath is copy) {
        self.jinit_Object_0();
        self.initFields_HttpFilePermissions();
        $!jf_file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($fullPath.toFileSystemString_0(), JR.c('org::allbinary::logic::communication::http::file::upload::FileUploadData').getInstance_0().jf_FILE));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
            $!jf_logUtil.putF_3((JR.s('Loading Privileges: ') ~ JR.s($fullPath.toFileSystemString_0())), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        if (self.isFile_0()) {
            $!jf_userRoles.add_1(JR.c('org::allbinary::business::user::role::BasicUserRoleFactory').getInstance_0().jf_ADMINISTRATOR);
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
            $!jf_logUtil.putF_3((JR.s('User Roles: ') ~ JR.str($!jf_userRoles)), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        }
        self;
    }
    method isFile_0() {
        return $!jf_file.isFile_0();
    }
    method getUserRoles_0() {
        return $!jf_userRoles;
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::HttpFilePermissions', org::allbinary::logic::communication::http::file::upload::HttpFilePermissions);

