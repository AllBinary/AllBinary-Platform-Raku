# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::ModifyTable;
my $jci_WorkFlowRequestHelper;

class admin::taghelpers::WorkFlowRequestHelper is admin::taghelpers::ModifyTable {
    has $.jf_logUtil is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_workFlowInterface is rw = Any;

    submethod TWEAK() { $jci_WorkFlowRequestHelper or admin::taghelpers::WorkFlowRequestHelper.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowRequestHelper;
        $jci_WorkFlowRequestHelper = True;
        admin::taghelpers::ModifyTable.jclinit;
    }

    method initFields_WorkFlowRequestHelper() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        self;
    }
    method jinit_WorkFlowRequestHelper_2($hashMap is copy, $pageContext is copy) {
        self.jinit_ModifyTable_0();
        self.initFields_WorkFlowRequestHelper();
        $!jf_workFlowInterface = JR.c('org::allbinary::logic::control::workflow::NewWorkFlowFactory').getInstance_0().getInstance_3($!jf_abeClientInformation, $hashMap, $pageContext);
        self;
    }
    method delete_0() {
        {
            my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
            JR.c('org::allbinary::data::tables::workflow::WorkFlowEntityFactory').getInstance_0().create2_0().delete_2($!jf_workFlowInterface.getName_0(), $stringUtil.jf_EMPTY_STRING);
            my $success = (JR.s((JR.s((JR.s((JR.s('Successfully Removed the workflow with ') ~ JR.s(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME))) ~ JR.s('= '))) ~ JR.s($!jf_workFlowInterface.getName_0()))) ~ JR.s(' from '));
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'delete()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN70454 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70454, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70454;
            {
                my $error = (JR.s((JR.s((JR.s((JR.s('Failed to remove workflow with ') ~ JR.s(JR.c('org::allbinary::logic::control::workflow::WorkFlowData').getInstance_0().jf_NAME))) ~ JR.s('= '))) ~ JR.s($!jf_workFlowInterface.getName_0()))) ~ JR.s(' from '));
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                    $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e);
                }
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($e));
                CATCH { default {
                    my $jcaughtN70823 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70823, JR.c('java::lang::Exception'))) {
                        my $e2 = $jcaughtN70823;
                my $error = 'Failed to get data from workflowinterface to set error string';
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                    $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'delete()', $e2);
                }
                return $error;
                    } else {
                        JR.throw($jcaughtN70823);
                    }
                } }
            }
                } else {
                    JR.throw($jcaughtN70454);
                }
            } }
        }
    }
    method insert_0() {
        {
            my $success = 'New User Successfully added to the Users Table';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'add()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71348 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71348, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71348;
            my $error = 'Failed to add User';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'add()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71348);
                }
            } }
        }
    }
    method update_0() {
        {
            my $success = 'Updated WorkFlow Successfully';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGS)) {
                $!jf_logUtil.putF_3($success, self, 'update()');
            }
            return $success;
            CATCH { default {
                my $jcaughtN71735 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71735, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71735;
            my $error = 'Failed to update WorkFlow';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'update()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71735);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::WorkFlowRequestHelper', admin::taghelpers::WorkFlowRequestHelper);

