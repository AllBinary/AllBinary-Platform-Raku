# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::input::mapping::PersistentInputMapping;
my $jci_PCGameInputMapping;

class org::allbinary::game::input::PCGameInputMapping is org::allbinary::game::input::mapping::PersistentInputMapping {

    submethod TWEAK() { $jci_PCGameInputMapping or org::allbinary::game::input::PCGameInputMapping.jclinit; }

    method jclinit() {
        return if $jci_PCGameInputMapping;
        $jci_PCGameInputMapping = True;
        org::allbinary::game::input::mapping::PersistentInputMapping.jclinit;
    }

    method initFields_PCGameInputMapping() {
        self;
    }
    method jinit_PCGameInputMapping_0() {
        self.jinit_PersistentInputMapping_1(JR.c('org::allbinary::game::configuration::persistance::GamePersistanceStrings').getInstance_0().jf_SAVED_INPUT_CONFIGURATION_RECORD_ID);
        self.initFields_PCGameInputMapping();
        self;
    }
    method init_1($abeClientInformation is copy) {
        self.jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_INIT);
        JR.c('org::allbinary::game::input::PCKeyFactory').getInstance_0();
        JR.c('org::allbinary::input::motion::gesture::TouchMotionGestureFactory').getInstance_0();
        JR.c('org::allbinary::input::motion::gesture::TrackballMotionGestureFactory').getInstance_0();
        JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0();
        self.org::allbinary::game::input::mapping::PersistentInputMapping::init_1($abeClientInformation);
        if (((self.getTotalMapped_0() == 0) || self.isDefaultNew_0())) {
            self.getInputMapping_0().addMapping_1(self.getDefault_0());
            self.save_1($abeClientInformation);
        }
    }
    method isDelete_1($input is copy) {
        if ((JR.same($input, JR.c('org::allbinary::game::input::PCKeyFactory').getInstance_0().jf_DEL))) {
            return True;
        } else {
            return False;
        }
    }
    method isSystemInput_1($input is copy) {
        return False;
    }
}


JR.register('org::allbinary::game::input::PCGameInputMapping', org::allbinary::game::input::PCGameInputMapping);

