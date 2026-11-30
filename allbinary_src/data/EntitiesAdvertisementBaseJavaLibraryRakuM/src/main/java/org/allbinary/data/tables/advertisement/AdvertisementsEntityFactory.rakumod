# Generated Code Do Not Modify
# package org.allbinary.data.tables.advertisement
use v6.d;
need JR;
need java::lang::Object;
my $jci_AdvertisementsEntityFactory;
my $jsf_AdvertisementsEntityFactory__CLASSNAME = 'org.allbinary.data.tables.AdvertisementEntity';

class org::allbinary::data::tables::advertisement::AdvertisementsEntityFactory is java::lang::Object {

    submethod TWEAK() { $jci_AdvertisementsEntityFactory or org::allbinary::data::tables::advertisement::AdvertisementsEntityFactory.jclinit; }

    method jclinit() {
        return if $jci_AdvertisementsEntityFactory;
        $jci_AdvertisementsEntityFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AdvertisementsEntityFactory or org::allbinary::data::tables::advertisement::AdvertisementsEntityFactory.jclinit; $jsf_AdvertisementsEntityFactory__CLASSNAME }

    method initFields_AdvertisementsEntityFactory() {
        self;
    }
    method jinit_AdvertisementsEntityFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdvertisementsEntityFactory();
        self;
    }
    method getInstance_0() {
        $jci_AdvertisementsEntityFactory or org::allbinary::data::tables::advertisement::AdvertisementsEntityFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('org::allbinary::data::tables::advertisement::AdvertisementsEntity').new.jinit_AdvertisementsEntity_0();
            CATCH { default {
                my $jcaughtN71053 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71053, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71053;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_ENTITYFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'AdvertisementEntityFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN71053);
                }
            } }
        }
    }
}


JR.register('org::allbinary::data::tables::advertisement::AdvertisementsEntityFactory', org::allbinary::data::tables::advertisement::AdvertisementsEntityFactory);

