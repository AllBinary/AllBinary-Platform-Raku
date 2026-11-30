# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_AuthenticationHelperUtil;
my $jsf_AuthenticationHelperUtil__instance = Any;

class admin::taghelpers::AuthenticationHelperUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AuthenticationHelperUtil or admin::taghelpers::AuthenticationHelperUtil.jclinit; }

    method jclinit() {
        return if $jci_AuthenticationHelperUtil;
        $jci_AuthenticationHelperUtil = True;
        $jsf_AuthenticationHelperUtil__instance = JR.c('admin::taghelpers::AuthenticationHelperUtil').new.jinit_AuthenticationHelperUtil_0();
    }
    method jsget_instance() is rw { $jci_AuthenticationHelperUtil or admin::taghelpers::AuthenticationHelperUtil.jclinit; $jsf_AuthenticationHelperUtil__instance }

    method initFields_AuthenticationHelperUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_AuthenticationHelperUtil_0() {
        self.jinit_Object_0();
        self.initFields_AuthenticationHelperUtil();
        self;
    }
    method getInstance_0() {
        $jci_AuthenticationHelperUtil or admin::taghelpers::AuthenticationHelperUtil.jclinit;
        return $jsf_AuthenticationHelperUtil__instance;
    }
    method isAuthorized_2($authenticationHelper is copy, $filePath is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_START) ~ JR.s($filePath)), self, 'isAuthorized()');
        }
        my $endIndex = JR.c('org::allbinary::logic::communication::http::request::HttpRequestUtil').getInstance_0().getLastSeparatorIndex_1($filePath);
        my $fullPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($filePath.substring_2(0, $endIndex))), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $downloadFilePermissions = JR.c('org::allbinary::logic::communication::http::file::upload::HttpFilePermissions').new.jinit_HttpFilePermissions_1($fullPath);
        my $userRoles = $downloadFilePermissions.getUserRoles_0();
        my $userRole = $authenticationHelper.getRole_0();
        my $basicUserRole = $userRole.getBasicUserRole_0();
        if ($userRoles.contains_1($basicUserRole)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3('Authorized', self, 'isAuthorized()');
            }
            return True;
        } else {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('Not Authorized: ') ~ JR.s($basicUserRole.toString_0())), self, 'isAuthorized()');
            }
            return False;
        }
    }
}


JR.register('admin::taghelpers::AuthenticationHelperUtil', admin::taghelpers::AuthenticationHelperUtil);

