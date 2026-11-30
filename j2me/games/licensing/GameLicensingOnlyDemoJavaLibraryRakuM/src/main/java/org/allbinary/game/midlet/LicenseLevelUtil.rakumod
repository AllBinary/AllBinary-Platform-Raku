# Generated Code Do Not Modify
# package org.allbinary.game.midlet
use v6.d;
need JR;
need java::lang::Object;
my $jci_LicenseLevelUtil;
my $jsf_LicenseLevelUtil__instance = Any;

class org::allbinary::game::midlet::LicenseLevelUtil is java::lang::Object {

    submethod TWEAK() { $jci_LicenseLevelUtil or org::allbinary::game::midlet::LicenseLevelUtil.jclinit; }

    method jclinit() {
        return if $jci_LicenseLevelUtil;
        $jci_LicenseLevelUtil = True;
        $jsf_LicenseLevelUtil__instance = JR.c('org::allbinary::game::midlet::LicenseLevelUtil').new.jinit_LicenseLevelUtil_0();
    }
    method jsget_instance() is rw { $jci_LicenseLevelUtil or org::allbinary::game::midlet::LicenseLevelUtil.jclinit; $jsf_LicenseLevelUtil__instance }

    method initFields_LicenseLevelUtil() {
        self;
    }

    method jinit_LicenseLevelUtil_0() {
        self.jinit_Object_0();
        self.initFields_LicenseLevelUtil();
        self;
    }
    method getInstance_0() {
        $jci_LicenseLevelUtil or org::allbinary::game::midlet::LicenseLevelUtil.jclinit;
        return $jsf_LicenseLevelUtil__instance;
    }
    method getMaxLevel_2($maxLevel is copy, $demoLevel is copy) {
        return $demoLevel;
    }
}


JR.register('org::allbinary::game::midlet::LicenseLevelUtil', org::allbinary::game::midlet::LicenseLevelUtil);

