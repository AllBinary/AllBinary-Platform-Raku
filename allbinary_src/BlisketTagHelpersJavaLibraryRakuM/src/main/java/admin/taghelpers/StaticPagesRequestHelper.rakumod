# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::AbContext;
need admin::taghelpers::TagHelperInterface;
my $jci_StaticPagesRequestHelper;

class admin::taghelpers::StaticPagesRequestHelper is org::allbinary::business::context::AbContext does admin::taghelpers::TagHelperInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_searchParams is rw = Any;
    has $.jf_xslFile is rw = Any;

    submethod TWEAK() { $jci_StaticPagesRequestHelper or admin::taghelpers::StaticPagesRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesRequestHelper;
        $jci_StaticPagesRequestHelper = True;
        org::allbinary::business::context::AbContext.jclinit;
    }

    method initFields_StaticPagesRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_StaticPagesRequestHelper_2($propertiesHashMap is copy, $pageContext is copy) {
        self.jinit_AbContext_2($propertiesHashMap, $pageContext);
        self.initFields_StaticPagesRequestHelper();
        $!jf_request = $pageContext.getRequest_0();
        $!jf_xslFile = $propertiesHashMap.get_1(JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0().jf_TEMPLATEFILENAME);
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_storeName = $!jf_request.getParameter_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        $!jf_searchParams = JR.c('org::allbinary::logic::control::search::SearchParams').new.jinit_SearchParams_1($!jf_request);
    }
    method email_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Generated Static Pages Notification Email', self, 'email');
            }
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($!jf_storeName);
            my $adminEmailSubject = 'Generated Static Pages Email Notification';
            my $adminEmailTextBody = (JR.s('Generated static pages for store: ') ~ JR.s($!jf_storeName));
            my $adminBasicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::AdminEmailInfo').new.jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody);
            my $storeAdminBasicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::StoreEmailInfo').new.jinit_StoreEmailInfo_3($storeFrontInterface, $adminEmailSubject, $adminEmailTextBody);
            my $storeAdminEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($storeAdminBasicEmailInfo);
            my $adminEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($adminBasicEmailInfo);
            my $adminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_2($!jf_abeClientInformation, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STOREGENERATINGSTATICPAGES);
            my $storeAdminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_3(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STOREGENERATINGSTATICPAGES, $!jf_abeClientInformation, $storeFrontInterface);
            $storeAdminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STOREGENERATINGSTATICPAGES, $storeAdminEmailInfo);
            $adminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STOREGENERATINGSTATICPAGES, $adminEmailInfo);
            CATCH { default {
                my $jcaughtN74093 = JR.caught($_);
                if (JR.instanceOf($jcaughtN74093, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN74093;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'email', $e);
            }
                } else {
                    JR.throw($jcaughtN74093);
                }
            } }
        }
    }
    method generateStaticPages_0() {
        {
            my $contentType = JR.c('org::allbinary::logic::communication::http::AcceptableResponseGenerator').getInstance_0().get_1($!jf_request);
            my $searchRequest = JR.c('org::allbinary::logic::control::search::SearchRequest').new.jinit_SearchRequest_6(Any, $!jf_searchParams, $!jf_xslFile, $contentType, self.getPropertiesHashMap_0(), self.getPageContext_0());
            my $success = JR.c('views::admin::inventory::listings::ProductListingFactory').getInstance_1($searchRequest).generateAll_1($!jf_storeName);
            self.email_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'generateStaticPages()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN75043 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75043, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75043;
            my $error = 'Failed to generate staticpages table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'generateStaticPages()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75043);
                }
            } }
        }
    }
    method makePublic_0() {
        {
            my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($!jf_storeName);
            my $fromAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s($storeFrontInterface.getTestHtmlPath_0()) ~ JR.s($storeFrontInterface.getStaticPath_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            my $toAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s((JR.s((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($storeFrontInterface.getName_0()))) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR))) ~ JR.s($storeFrontInterface.getStaticPath_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().copy_2($fromAbPath, $toAbPath);
            my $success = 'Made Public';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'makePublic()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN75652 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75652, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75652;
            my $error = 'Failed to makePublic';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'makePublic()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75652);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::StaticPagesRequestHelper', admin::taghelpers::StaticPagesRequestHelper);

