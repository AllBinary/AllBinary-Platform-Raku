# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement.areas
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementAreasEntityFactory;
my $jsf_AdvertisementAreasEntityFactory__CLASSNAME = 'org.allbinary.data.tables.AdvertisementEntity';

class org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_AdvertisementAreasEntityFactory or org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementAreasEntityFactory;
        $jci_AdvertisementAreasEntityFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AdvertisementAreasEntityFactory or org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityFactory.jclinit; $jsf_AdvertisementAreasEntityFactory__CLASSNAME }

    method initFields_AdvertisementAreasEntityFactory() {
        self;
    }
    method jinit_AdvertisementAreasEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementAreasEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_AdvertisementAreasEntityFactory or org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntity').new.jinit_AdvertisementAreasEntity_0();
            CATCH { default {
                my $jcaughtN71065 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71065, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71065;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'AdvertisementAreasEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71065);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityFactory', org::allbinary::data::tables::advertisement::areas::AdvertisementAreasEntityFactory);

