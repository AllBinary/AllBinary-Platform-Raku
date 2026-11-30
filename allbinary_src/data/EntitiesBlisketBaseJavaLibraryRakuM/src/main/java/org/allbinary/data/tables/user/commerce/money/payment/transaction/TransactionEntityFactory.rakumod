# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransactionEntityFactory;
my $jsf_TransactionEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransactionEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_TransactionEntityFactory;
        $jci_TransactionEntityFactory = True;
        $jsf_TransactionEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory').new.jinit_TransactionEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_TransactionEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory.jclinit; $jsf_TransactionEntityFactory__instance }

    method initFields_TransactionEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransactionEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory.jclinit;
        return $jsf_TransactionEntityFactory__instance;
    }
    method jinit_TransactionEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransactionEntityFactory();
        self;
    }
    method getTransactionEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntity').new.jinit_TransactionEntity_0();
            CATCH { default {
                my $jcaughtN71121 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71121, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71121;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71121);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory', org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionEntityFactory);

