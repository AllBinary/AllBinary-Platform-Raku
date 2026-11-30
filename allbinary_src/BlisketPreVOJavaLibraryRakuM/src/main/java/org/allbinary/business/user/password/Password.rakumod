# Generated Code Do Not Modify
# package org.allbinary.business.user.password
use v6.d;
need JR;
need java::lang::Object;
my $jci_Password;

class org::allbinary::business::user::password::Password is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_password is rw = Any;

    submethod TWEAK() { $jci_Password or org::allbinary::business::user::password::Password.jclinit; }

    method jclinit() {
        return if $jci_Password;
        $jci_Password = True;
    }

    method initFields_Password() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_Password_1($password is copy) {
        self.jinit_Object_0();
        self.initFields_Password();
        $!jf_password = $password;
        self;
    }
    method set_1($value is copy) {
        $!jf_password = $value;
    }
    method get_0() {
        return $!jf_password;
    }
    method isValid_0() {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $valid = True;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VALIDATION)) {
                $!jf_logUtil.putF_3((JR.s('Password: ') ~ JR.s($!jf_password)), self, $commonStrings.jf_IS_VALID);
            }
            if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_password, 6, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VALIDATION)) {
                    $!jf_logUtil.putF_3('Password is invalid', self, $commonStrings.jf_IS_VALID);
                }
                $valid = False;
            }
            return $valid;
            CATCH { default {
                my $jcaughtN70700 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70700, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70700;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VALIDATIONERROR)) {
                $!jf_logUtil.put_4('Failed to validate form', 'Password', $commonStrings.jf_IS_VALID, $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN70700);
                }
            } }
        }
    }
    method getValidationInfo_0() {
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_password, 6, JR.c('org::allbinary::business::user::UserData').jsget_MAXLEN))) {
            return 'Please enter a Password with more than 6 characters.<br />';
        }
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        return $stringUtil.jf_EMPTY_STRING;
    }
    method toVector_1($secret is copy) {
        $!jf_password = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getNonNull_1($!jf_password);
        my $random = JR.c('java::util::Random').new.jinit_Random_0().nextInt_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').jsget_KEYMAX);
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($random.toString_0());
        $vector.add_1($secret);
        $vector.add_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1($random).encrypt_1($!jf_password));
        return $vector;
    }
    method toHashMap_1($secret is copy) {
        $!jf_password = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().getNonNull_1($!jf_password);
        my $values = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $random = JR.c('java::util::Random').new.jinit_Random_0().nextInt_1(JR.c('org::allbinary::logic::control::crypt::SuperCrypt').jsget_KEYMAX);
        $values.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENCRYPTION, $random.toString_0());
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_SECRET, $secret);
        $values.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD, JR.c('org::allbinary::logic::control::crypt::SuperCrypt').new.jinit_SuperCrypt_1($random).encrypt_1($!jf_password));
        return $values;
    }
}


JR.register('org::allbinary::business::user::password::Password', org::allbinary::business::user::password::Password);

