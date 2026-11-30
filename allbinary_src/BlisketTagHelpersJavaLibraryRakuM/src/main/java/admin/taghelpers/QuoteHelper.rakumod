# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_QuoteHelper;

class admin::taghelpers::QuoteHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_weblisketSession is rw = Any;
    has $.jf_storeFrontInterface is rw = Any;
    has $.jf_portion is rw = Any;

    submethod TWEAK() { $jci_QuoteHelper or admin::taghelpers::QuoteHelper.jclinit; }

    method jclinit() {
        return if $jci_QuoteHelper;
        $jci_QuoteHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }

    method initFields_QuoteHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_QuoteHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_QuoteHelper();
        my $storeName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((($storeName).defined)) {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1($storeName);
        } else {
            $!jf_storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFront').new.jinit_StoreFront_0();
        }
        $!jf_weblisketSession = JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSession').new.jinit_WeblisketSession_2($hashMap, $pageContext);
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method emailUser_1($quoteRequest is copy) {
        my $user = JR.c('org::allbinary::data::tables::user::UserEntityFactory').getInstance_0().getUser_1($quoteRequest.getUserName_0());
        my $userEmailSubject = 'Quote Request Receipt';
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('This is just a verification email. ');
        $stringBuffer.append_1('We usually respond to quote request within 24 hours.');
        $stringBuffer.append_1("\n\nThank You For Your Business.");
        my $userEmailTextBody = $stringBuffer.toString_0();
        my $basicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::StoreEmailInfo').new.jinit_StoreEmailInfo_3($!jf_storeFrontInterface, $userEmailSubject, $userEmailTextBody);
        my $emailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($basicEmailInfo);
        my $userEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons').getInstance_0().getInstance_3($!jf_abeClientInformation, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_QUOTEREQUEST, $user);
        $userEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_QUOTEREQUEST, $emailInfo);
    }
    method emailAdmins_1($quoteRequest is copy) {
        my $adminEmailSubject = 'Quote Request';
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1("\nUserName: ");
        $stringBuffer.append_1($quoteRequest.getUserName_0());
        $stringBuffer.append_1("\nProject Info: \n");
        $stringBuffer.append_1($quoteRequest.getProjectInfo_0());
        $stringBuffer.append_1("\nUser Comments: \n");
        $stringBuffer.append_1($quoteRequest.getUserComments_0());
        $stringBuffer.append_1("\nBudget: \n");
        $stringBuffer.append_1($quoteRequest.getBudget_0());
        $stringBuffer.append_1("\nTime Frame: \n");
        $stringBuffer.append_1($quoteRequest.getTimeFrame_0());
        $stringBuffer.append_1("\nComments: \n");
        $stringBuffer.append_1($quoteRequest.getComments_0());
        my $adminEmailTextBody = $stringBuffer.toString_0();
        my $basicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::StoreEmailInfo').new.jinit_StoreEmailInfo_3($!jf_storeFrontInterface, $adminEmailSubject, $adminEmailTextBody);
        my $emailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($basicEmailInfo);
        my $storeAdminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_2($!jf_abeClientInformation, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_QUOTEREQUEST);
        my $adminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::StoreAdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_3(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_QUOTEREQUEST, $!jf_abeClientInformation, $!jf_storeFrontInterface);
        $storeAdminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_QUOTEREQUEST, $emailInfo);
        $adminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_QUOTEREQUEST, $emailInfo);
    }
    method email_0() {
        {
            my $quoteRequestEntity = JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0();
            my $userName = $!jf_weblisketSession.getUserName_0();
            my $vector = $quoteRequestEntity.getIds_1($userName);
            my $id = 0;
            my $size = $vector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $nextId = ($vector.get_1($index)).intValue_0();
                if (($id < $nextId)) {
                    $id = $nextId;
                }
            }
            }
            my $quoteRequest = $quoteRequestEntity.get_2($userName, $id);
            if ((($quoteRequest).defined)) {
                self.emailUser_1($quoteRequest);
                self.emailAdmins_1($quoteRequest);
                return 'Thank You For Your Business.<p/>';
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Quote Request'));
            }
            CATCH { default {
                my $jcaughtN79240 = JR.caught($_);
                if (JR.instanceOf($jcaughtN79240, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN79240;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_FAILURE, self, 'email', $e);
            }
            return 'Thank You For Your Business.<p>';
                } else {
                    JR.throw($jcaughtN79240);
                }
            } }
        }
    }
    method drop_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0().dropTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN80086 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80086, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80086;
            my $error = 'Failed to drop QuoteRequest table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN80086);
                }
            } }
        }
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0().createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN80527 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80527, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80527;
            my $error = 'Failed to create new QuoteRequest table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN80527);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN80938 = JR.caught($_);
                if (JR.instanceOf($jcaughtN80938, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN80938;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN80938);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::user::quoterequest::QuoteRequestEntityFactory').getInstance_0().getQuoteRequestEntityInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN81421 = JR.caught($_);
                if (JR.instanceOf($jcaughtN81421, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN81421;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN81421);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::QuoteHelper', admin::taghelpers::QuoteHelper);

