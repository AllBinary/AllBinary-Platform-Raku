# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.email
use v6.d;
need JR;
need java::lang::Object;
my $jci_NewPasswordEmail;

class org::allbinary::logic::communication::smtp::email::NewPasswordEmail is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_userInterface is rw = Any;
    has $.jf_newPassword is rw = Any;

    submethod TWEAK() { $jci_NewPasswordEmail or org::allbinary::logic::communication::smtp::email::NewPasswordEmail.jclinit; }

    method jclinit() {
        return if $jci_NewPasswordEmail;
        $jci_NewPasswordEmail = True;
    }

    method initFields_NewPasswordEmail() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_NewPasswordEmail_3($abeClientInformation is copy, $userInterface is copy, $newPassword is copy) {
        self.jinit_Object_0();
        self.initFields_NewPasswordEmail();
        $!jf_abeClientInformation = $abeClientInformation;
        $!jf_userInterface = $userInterface;
        $!jf_newPassword = $newPassword;
        self;
    }
    method process_0() {
        self.notifyStoreAdmin_0();
        self.notifyUser_0();
    }
    method notifyStoreAdmin_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('notifyStoreAdmin', self, 'notifyStoreAdmin');
            }
            my $emailSubject = (JR.s('New Password For User: ') ~ JR.s($!jf_userInterface.getUserName_0()));
            my $emailBody = (JR.s('New Password: ') ~ JR.s($!jf_newPassword));
            my $basicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::AdminEmailInfo').new.jinit_AdminEmailInfo_2($emailSubject, $emailBody);
            my $emailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($basicEmailInfo);
            my $adminUserEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::AdminUserEmailEventHandlerSingletons').getInstance_0().getInstance_2($!jf_abeClientInformation, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_NEWPASSWORD);
            $adminUserEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_NEWPASSWORD, $emailInfo);
            CATCH { default {
                my $jcaughtN70752 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70752, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70752;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'emailAdmin', $e);
            }
                } else {
                    JR.throw($jcaughtN70752);
                }
            } }
        }
    }
    method notifyUser_0() {
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
                $!jf_logUtil.putF_3('Email User', self, 'notifyUser()');
            }
            my $subject = 'New Password';
            my $body = (JR.s('New Password: ') ~ JR.s($!jf_newPassword));
            my $basicEmailInfo = JR.c('org::allbinary::logic::communication::smtp::info::AdminEmailInfo').new.jinit_AdminEmailInfo_2($subject, $body);
            my $emailInfo = JR.c('org::allbinary::logic::communication::smtp::info::EmailInfo').new.jinit_EmailInfo_1($basicEmailInfo);
            my $userEmailEventHandler = JR.c('org::allbinary::logic::communication::smtp::event::handler::factory::UserEmailEventHandlerSingletons').getInstance_0().getInstance_3($!jf_abeClientInformation, JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_NEWPASSWORD, $!jf_userInterface);
            $userEmailEventHandler.receiveEmailInfo_2(JR.c('org::allbinary::logic::communication::smtp::event::UserEmailEventNameData').jsget_NEWPASSWORD, $emailInfo);
            CATCH { default {
                my $jcaughtN71413 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71413, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71413;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGINGERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'notifyUser', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN71413);
                }
            } }
        }
    }
}


JR.register('org::allbinary::logic::communication::smtp::email::NewPasswordEmail', org::allbinary::logic::communication::smtp::email::NewPasswordEmail);

