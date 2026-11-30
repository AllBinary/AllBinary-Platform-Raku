# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::BasicTable;
my $jci_StoreFrontsHelper;
my $jsf_StoreFrontsHelper__CLASS = 'class';
my $jsf_StoreFrontsHelper__TEXT = 'text';

class admin::taghelpers::StoreFrontsHelper is admin::taghelpers::BasicTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_portion is rw = Any;
    has $.jf_commonPhoneStrings is rw = Any;

    submethod TWEAK() { $jci_StoreFrontsHelper or admin::taghelpers::StoreFrontsHelper.jclinit; }

    method jclinit() {
        return if $jci_StoreFrontsHelper;
        $jci_StoreFrontsHelper = True;
        admin::taghelpers::BasicTable.jclinit;
    }
    method jsget_CLASS() is rw { $jci_StoreFrontsHelper or admin::taghelpers::StoreFrontsHelper.jclinit; $jsf_StoreFrontsHelper__CLASS }
    method jsget_TEXT() is rw { $jci_StoreFrontsHelper or admin::taghelpers::StoreFrontsHelper.jclinit; $jsf_StoreFrontsHelper__TEXT }

    method initFields_StoreFrontsHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        self;
    }
    method jinit_StoreFrontsHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_BasicTable_0();
        self.initFields_StoreFrontsHelper();
        $!jf_portion = JR.c('org::allbinary::business::installer::Portion').new.jinit_Portion_1($hashMap);
        self;
    }
    method drop_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0().dropTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, self.jf_commonStrings.jf_DROP);
            }
            return $success;
            CATCH { default {
                my $jcaughtN70760 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70760, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70760;
            my $error = 'Failed to drop storefronts table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_DROP, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70760);
                }
            } }
        }
    }
    method create_0() {
        {
            my $success = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0().createTable_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'create()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71201 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71201, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71201;
            my $error = 'Failed to create new storefronts table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'create()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71201);
                }
            } }
        }
    }
    method restore_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().restoreTable_2(JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0(), $!jf_portion);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'restore()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN71609 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71609, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71609;
            my $error = 'Failed to restore backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'restore()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71609);
                }
            } }
        }
    }
    method backup_0() {
        {
            my $success = 'Restore Successful';
            my $result = JR.c('org::allbinary::logic::communication::sql::AbSqlTableUtil').getInstance_0().backupTable_1(JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0());
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'backup()');
            }
            return $result;
            CATCH { default {
                my $jcaughtN72092 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72092, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72092;
            my $error = 'Failed to make backup';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'backup()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72092);
                }
            } }
        }
    }
    method generateSelect_0() {
        {
            my $success = JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE;
            my $storeNamesVector = JR.c('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntityFactory').getInstance_0().getStoreFrontsEntityInstance_0().getStoreFrontNames_0();
            my $storeSelect = JR.c('org::allbinary::logic::visual::dhtml::html::select::HtmlSelect').new.jinit_HtmlSelect_4(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $!jf_commonPhoneStrings.jf_ONE, JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_SELECTSTORENAME, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            $storeSelect.addAttribute_2($jsf_StoreFrontsHelper__CLASS, $jsf_StoreFrontsHelper__TEXT);
            my $size = $storeNamesVector.size_0();
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $storeName = $storeNamesVector.get_1($index);
                $storeSelect.addOption_1($storeName);
            }
            }
            $success = (JR.str($success) ~ JR.str($storeSelect));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'generateSelect()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN72698 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72698, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72698;
            my $error = 'Failed to generate storefronts select';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'generateSelect()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN72698);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::StoreFrontsHelper', admin::taghelpers::StoreFrontsHelper);

