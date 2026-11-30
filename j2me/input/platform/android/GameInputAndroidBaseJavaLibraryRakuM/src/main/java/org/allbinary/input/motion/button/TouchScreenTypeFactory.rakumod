# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchScreenTypeFactory;
my $jsf_TouchScreenTypeFactory__instance = Any;

class org::allbinary::input::motion::button::TouchScreenTypeFactory is java::lang::Object {

    submethod TWEAK() { $jci_TouchScreenTypeFactory or org::allbinary::input::motion::button::TouchScreenTypeFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchScreenTypeFactory;
        $jci_TouchScreenTypeFactory = True;
        $jsf_TouchScreenTypeFactory__instance = JR.c('org::allbinary::input::motion::button::TouchScreenTypeFactory').new.jinit_TouchScreenTypeFactory_0();
    }
    method jsget_instance() is rw { $jci_TouchScreenTypeFactory or org::allbinary::input::motion::button::TouchScreenTypeFactory.jclinit; $jsf_TouchScreenTypeFactory__instance }

    method initFields_TouchScreenTypeFactory() {
        self;
    }

    method jinit_TouchScreenTypeFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchScreenTypeFactory();
        self;
    }
    method getInstance_0() {
        $jci_TouchScreenTypeFactory or org::allbinary::input::motion::button::TouchScreenTypeFactory.jclinit;
        return $jsf_TouchScreenTypeFactory__instance;
    }
    method update_1($activity is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $touchScreenFactory = JR.c('org::allbinary::input::motion::button::TouchScreenFactory').getInstance_0();
        my $touchScreenTypesFactory = JR.c('org::allbinary::input::motion::button::TouchScreenTypesFactory').getInstance_0();
        my $configuration = $activity.getResources_0().getConfiguration_0();
        my $touchScreen = $configuration.jf_touchscreen;
        if ((JR.same($touchScreen, JR.c('android::content::res::Configuration').jsget_TOUCHSCREEN_FINGER))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.jf_FINGER);
            if ((!$touchScreenFactory.isTouch_0())) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', self, $commonStrings.jf_PROCESS);
                $touchScreenFactory.setTouch_1(True);
            }
        } elsif ((JR.same($touchScreen, JR.c('android::content::res::Configuration').jsget_TOUCHSCREEN_STYLUS))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.jf_STYLUS);
            if ((!$touchScreenFactory.isTouch_0())) {
                JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it', self, $commonStrings.jf_PROCESS);
                $touchScreenFactory.setTouch_1(True);
            }
        } elsif ((JR.same($touchScreen, JR.c('android::content::res::Configuration').jsget_TOUCHSCREEN_NOTOUCH))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.jf_NOTOUCH);
        } elsif ((JR.same($touchScreen, JR.c('android::content::res::Configuration').jsget_TOUCHSCREEN_UNDEFINED))) {
            $touchScreenFactory.setTouchScreenType_1($touchScreenTypesFactory.jf_UNDEFINED);
        }
    }
}


JR.register('org::allbinary::input::motion::button::TouchScreenTypeFactory', org::allbinary::input::motion::button::TouchScreenTypeFactory);

