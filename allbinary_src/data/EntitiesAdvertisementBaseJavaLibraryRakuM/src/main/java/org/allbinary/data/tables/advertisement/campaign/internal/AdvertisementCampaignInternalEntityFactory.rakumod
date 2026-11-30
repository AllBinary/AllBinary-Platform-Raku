# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.campaign.internal
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementCampaignInternalEntityFactory;
my $jsf_AdvertisementCampaignInternalEntityFactory__CLASSNAME = 'org.allbinary.data.tables.AdvertisementCampaignEntity';

class org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_AdvertisementCampaignInternalEntityFactory or org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementCampaignInternalEntityFactory;
        $jci_AdvertisementCampaignInternalEntityFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AdvertisementCampaignInternalEntityFactory or org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityFactory.jclinit; $jsf_AdvertisementCampaignInternalEntityFactory__CLASSNAME }

    method initFields_AdvertisementCampaignInternalEntityFactory() {
        self;
    }
    method jinit_AdvertisementCampaignInternalEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementCampaignInternalEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_AdvertisementCampaignInternalEntityFactory or org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntity').new.jinit_AdvertisementCampaignInternalEntity_0();
            CATCH { default {
                my $jcaughtN71128 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71128, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71128;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'AdvertisementCampaignEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71128);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityFactory', org::allbinary::data::tables::advertisement::campaign::internal::AdvertisementCampaignInternalEntityFactory);

