# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.transaction
use v6.d;
need JR;
need java::lang::Object;
my $jci_TransactionResultEntityFactory;
my $jsf_TransactionResultEntityFactory__instance = Any;

class org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransactionResultEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_TransactionResultEntityFactory;
        $jci_TransactionResultEntityFactory = True;
        $jsf_TransactionResultEntityFactory__instance = JR.c('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory').new.jinit_TransactionResultEntityFactory_0();
    }
    method jsget_instance() is rw { $jci_TransactionResultEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory.jclinit; $jsf_TransactionResultEntityFactory__instance }

    method initFields_TransactionResultEntityFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_TransactionResultEntityFactory or org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory.jclinit;
        return $jsf_TransactionResultEntityFactory__instance;
    }
    method jinit_TransactionResultEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransactionResultEntityFactory();
        self;
    }
    method getTransactionResultEntityInstance_0() {
        {
            return JR.c('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntity').new.jinit_TransactionResultEntity_0();
            CATCH { default {
                my $jcaughtN71279 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71279, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71279;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71279);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory', org::allbinary::data::tables::user::commerce::money::payment::transaction::TransactionResultEntityFactory);

