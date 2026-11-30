# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_StoreFrontsRequestHelper;

class admin::taghelpers::StoreFrontsRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_pageContext is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_modifyingStoreFrontInterface is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_StoreFrontsRequestHelper or admin::taghelpers::StoreFrontsRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontsRequestHelper;
        $jci_StoreFrontsRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_StoreFrontsRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_StoreFrontsRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_StoreFrontsRequestHelper();
        $!jf_pageContext = $pageContext;
        $!jf_request = $pageContext.getRequest_0();
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self.getFormData_0();
        self;
    }
    method getFormData_0() {
        $!jf_storeName = $!jf_weblisketSession.getStoreName_0();
        $!jf_modifyingStoreFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFront').new.jinit_StoreFront_1($!jf_request);
    }
    method update_0() {
        {
            my $success = 'Updated Successfully';
            my $hashMapData = $!jf_modifyingStoreFrontInterface.toHashMap_0();
            JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0().update_1($hashMapData);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN73953 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73953, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73953;
            my $error = 'Failed to update storefronts table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN73953);
                }
            } }
        }
    }
    method sendStoreCreatedEmails_0() {
        my $storeManagerEmailSubject = (JR.s('Store Manager Nofification For Store: ') ~ JR.s($!jf_modifyingStoreFrontInterface.getName_0()));
        my $adminEmailSubject = (JR.s('Admin Notification For Store: ') ~ JR.s($!jf_modifyingStoreFrontInterface.getName_0()));
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Store Created: ');
        $stringBuffer.append_1($!jf_modifyingStoreFrontInterface.getName_0());
        $stringBuffer.append_1("\n\n");
        $stringBuffer.append_1("Click here for the Admin Interface:\n");
        $stringBuffer.append_1($!jf_modifyingStoreFrontInterface.getCurrentHomeHostName_0());
        $stringBuffer.append_1("/admin/login.jsp\n\n");
        $stringBuffer.append_1("Goto Your Store:\n");
        $stringBuffer.append_1($!jf_modifyingStoreFrontInterface.getCurrentHomeHostName_0());
        $stringBuffer.append_1($!jf_modifyingStoreFrontInterface.getName_0());
        $stringBuffer.append_1('/index.jsp');
        $stringBuffer.append_1("\n\n");
        $stringBuffer.append_1('UserName: ');
        $stringBuffer.append_1($!jf_weblisketSession.getUserName_0());
        my $adminEmailTextBody = $stringBuffer.toString_0();
        my $adminBasicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::AdminEmailInfo').new.jinit_AdminEmailInfo_2($adminEmailSubject, $adminEmailTextBody);
        my $storeAdminBasicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::StoreEmailInfo').new.jinit_StoreEmailInfo_3($!jf_modifyingStoreFrontInterface, $storeManagerEmailSubject, $adminEmailTextBody);
        my $storeAdminEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($storeAdminBasicEmailInfo);
        my $adminEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($adminBasicEmailInfo);
        my $adminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_2($!jf_abeClientInformation, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STORECREATED);
        my $storeAdminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_3(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STORECREATED, $!jf_abeClientInformation, $!jf_modifyingStoreFrontInterface);
        $storeAdminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STORECREATED, $storeAdminEmailInfo);
        $adminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_STORECREATED, $adminEmailInfo);
    }
    method install_0() {
        {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Intall StoreFront Successfully: ');
            $stringBuffer.appendint_1($!jf_portion.getCurrent_0().intValue_0());
            $stringBuffer.append_1(' of ');
            $stringBuffer.appendint_1($!jf_portion.getTotal_0().intValue_0());
            my $success = $stringBuffer.toString_0();
            $!jf_modifyingStoreFrontInterface.install_2($!jf_portion.getCurrent_0().intValue_0(), $!jf_portion.getTotal_0().intValue_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'install()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN75605 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75605, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75605;
            my $error = 'Failed to Install storefront';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'install()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN75605);
                }
            } }
        }
    }
    method insert_0() {
        {
            my $success = 'Added Successfully';
            my $values = $!jf_modifyingStoreFrontInterface.toVector_0();
            JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0().insert_1($values);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN76277 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76277, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76277;
            my $error = 'Failed to add storefront';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN76277);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $success = 'Delete Successfully';
            JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0().delete_1($!jf_storeName);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN76757 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76757, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76757;
            my $error = 'Failed to delete storefronts table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN76757);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::StoreFrontsRequestHelper', admin::taghelpers::StoreFrontsRequestHelper);

