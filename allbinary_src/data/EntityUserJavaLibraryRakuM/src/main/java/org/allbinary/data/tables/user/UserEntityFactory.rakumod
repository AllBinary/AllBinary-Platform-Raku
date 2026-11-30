# Generated Code Do Not Modify
# package org.allbinary.data.tables.user
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserEntityFactory;

class org::allbinary::data::tables::user::UserEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_UserEntityFactory or org::allbinary::data::tables::user::UserEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_UserEntityFactory;
        $jci_UserEntityFactory = True;
    }

    method initFields_UserEntityFactory() {
        self;
    }
    method jinit_UserEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_UserEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_UserEntityFactory or org::allbinary::data::tables::user::UserEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::user::UserEntity').new.jinit_UserEntity_0();
            CATCH { default {
                my $jcaughtN71480 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71480, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71480;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'UserEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71480);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::UserEntityFactory', org::allbinary::data::tables::user::UserEntityFactory);

