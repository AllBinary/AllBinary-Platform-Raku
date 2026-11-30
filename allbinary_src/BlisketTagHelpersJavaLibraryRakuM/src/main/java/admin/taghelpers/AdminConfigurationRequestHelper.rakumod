# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_AdminConfigurationRequestHelper;

class admin::taghelpers::AdminConfigurationRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_request is rw = Any;

    submethod TWEAK() { $jci_AdminConfigurationRequestHelper or admin::taghelpers::AdminConfigurationRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationRequestHelper;
        $jci_AdminConfigurationRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_AdminConfigurationRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AdminConfigurationRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_AdminConfigurationRequestHelper();
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_CONSTRUCTOR, self, self.jf_commonStrings.jf_CONSTRUCTOR);
        }
        $!jf_request = $pageContext.getRequest_0();
        self;
    }
    method insert_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, 'insert()');
            }
            my $success = 'Successfully inserted AdminConfiguration';
            my $adminConfigurationInterface = JR.c('org::allbinary::business::user::modules::admin::configuration::AdminConfiguration').new.jinit_AdminConfiguration_1($!jf_request);
            $adminConfigurationInterface.write_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'insert()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN68733 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68733, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68733;
            my $error = 'Failed to created AdminConfiguration';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'insert()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN68733);
                }
            } }
        }
    }
    method delete_0() {
        {
            my $success = 'Successfully deleted AdminConfiguration';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN69315 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69315, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69315;
            my $error = 'Failed to delete';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69315);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Updated AdminConfiguration Successful';
            my $adminConfigurationInterface = JR.c('org::allbinary::business::user::modules::admin::configuration::AdminConfiguration').new.jinit_AdminConfiguration_1($!jf_request);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN69698 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69698, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69698;
            my $error = 'Failed to update';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN69698);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::AdminConfigurationRequestHelper', admin::taghelpers::AdminConfigurationRequestHelper);

