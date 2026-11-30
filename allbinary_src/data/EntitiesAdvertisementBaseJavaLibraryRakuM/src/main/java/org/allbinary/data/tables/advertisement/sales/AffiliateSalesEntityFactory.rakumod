# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.sales
use v6.d;
need JR;
need java::lang::Object;
my $jci_AffiliateSalesEntityFactory;
my $jsf_AffiliateSalesEntityFactory__CLASSNAME = 'org.allbinary.data.tables.AffiliatesSalesEntity';

class org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_AffiliateSalesEntityFactory or org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_AffiliateSalesEntityFactory;
        $jci_AffiliateSalesEntityFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AffiliateSalesEntityFactory or org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityFactory.jclinit; $jsf_AffiliateSalesEntityFactory__CLASSNAME }

    method initFields_AffiliateSalesEntityFactory() {
        self;
    }
    method jinit_AffiliateSalesEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_AffiliateSalesEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_AffiliateSalesEntityFactory or org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntity').new.jinit_AffiliateSalesEntity_0();
            CATCH { default {
                my $jcaughtN71041 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71041, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71041;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'AffiliateEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71041);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityFactory', org::allbinary::data::tables::advertisement::sales::AffiliateSalesEntityFactory);

