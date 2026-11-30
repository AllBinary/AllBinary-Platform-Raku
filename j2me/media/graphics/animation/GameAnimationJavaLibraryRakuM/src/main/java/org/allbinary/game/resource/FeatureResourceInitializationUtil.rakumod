# Generated Code Do Not Modify
# package org.allbinary.game.resource
use v6.d;
need JR;
need java::lang::Object;
my $jci_FeatureResourceInitializationUtil;
my $jsf_FeatureResourceInitializationUtil__instance = Any;

class org::allbinary::game::resource::FeatureResourceInitializationUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_FeatureResourceInitializationUtil or org::allbinary::game::resource::FeatureResourceInitializationUtil.jclinit; }

    method jclinit() {
        return if $jci_FeatureResourceInitializationUtil;
        $jci_FeatureResourceInitializationUtil = True;
        $jsf_FeatureResourceInitializationUtil__instance = JR.c('org::allbinary::game::resource::FeatureResourceInitializationUtil').new.jinit_FeatureResourceInitializationUtil_0();
    }
    method jsget_instance() is rw { $jci_FeatureResourceInitializationUtil or org::allbinary::game::resource::FeatureResourceInitializationUtil.jclinit; $jsf_FeatureResourceInitializationUtil__instance }

    method initFields_FeatureResourceInitializationUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_FeatureResourceInitializationUtil_0() {
        self.jinit_Object_0();
        self.initFields_FeatureResourceInitializationUtil();
        self;
    }
    method getInstance_0() {
        $jci_FeatureResourceInitializationUtil or org::allbinary::game::resource::FeatureResourceInitializationUtil.jclinit;
        return $jsf_FeatureResourceInitializationUtil__instance;
    }
    method init_1($level is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_logUtil.putF_3($commonStrings.jf_START, self, $commonStrings.jf_INIT);
        my $featuredResourceFactory = JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0();
        $featuredResourceFactory.init_1($level);
        JR.c('org::allbinary::game::resource::FeaturedResourceRelativeRelationshipFactory').getInstance_0().init_1($level);
    }
}


JR.register('org::allbinary::game::resource::FeatureResourceInitializationUtil', org::allbinary::game::resource::FeatureResourceInitializationUtil);

