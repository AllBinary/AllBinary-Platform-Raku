# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::init::Init;
my $jci_TouchButtonAndroidResources;

class org::allbinary::android::input::motion::button::TouchButtonAndroidResources is org::allbinary::init::Init {

    submethod TWEAK() { $jci_TouchButtonAndroidResources or org::allbinary::android::input::motion::button::TouchButtonAndroidResources.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonAndroidResources;
        $jci_TouchButtonAndroidResources = True;
        org::allbinary::init::Init.jclinit;
    }

    method initFields_TouchButtonAndroidResources() {
        self;
    }

    method jinit_TouchButtonAndroidResources_0() {
        self.jinit_Init_0();
        self.initFields_TouchButtonAndroidResources();
        self;
    }
    method init_0() {
        my $resourceUtil = JR.c('org::allbinary::data::resource::ResourceUtil').getInstance_0();
        my $androidResources = JR.c('org::allbinary::AndroidResources').getInstance_0();
        my $RESOURCE_STRING_ARRAY = [JR.c('org::allbinary::input::motion::button::TouchButtonBlankResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonGenericActionResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonStartResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonUpResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonDownResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonTurnLeftResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonTurnRightResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonStrafeLeftResource').getInstance_0(), JR.c('org::allbinary::input::motion::button::TouchButtonStrafeRightResource').getInstance_0(),];
        my $RESOURCE_ARRAY = JR.newArray($RESOURCE_STRING_ARRAY.elems, 0);
        if ((JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0().jf_STANDARD_BUTTON_SIZE == 128)) {
            $RESOURCE_ARRAY[0] = $androidResources.jf_raw.jf_touch_button_128_by_128;
            $RESOURCE_ARRAY[1] = $androidResources.jf_raw.jf_touch_button_generic_action_128_by_128;
            $RESOURCE_ARRAY[2] = $androidResources.jf_raw.jf_touch_button_start_128_by_128;
            $RESOURCE_ARRAY[3] = $androidResources.jf_raw.jf_touch_button_up_arrow_128_by_128;
            $RESOURCE_ARRAY[4] = $androidResources.jf_raw.jf_touch_button_down_arrow_128_by_128;
            $RESOURCE_ARRAY[5] = $androidResources.jf_raw.jf_touch_button_turn_left_arrow_128_by_128;
            $RESOURCE_ARRAY[6] = $androidResources.jf_raw.jf_touch_button_turn_right_arrow_128_by_128;
            $RESOURCE_ARRAY[7] = $androidResources.jf_raw.jf_touch_button_strafe_left_arrow_128_by_128;
            $RESOURCE_ARRAY[8] = $androidResources.jf_raw.jf_touch_button_strafe_right_arrow_128_by_128;
            if (JR.c('org::allbinary::logic::system::os::OperatingSystemFactory').getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
                $resourceUtil.addResource_2($RESOURCE_STRING_ARRAY[2].jf_HINT, JR.c('java::lang::Integer').valueOf_1($androidResources.jf_raw.jf_ouya_o));
            }
        } else {
            $RESOURCE_ARRAY[0] = $androidResources.jf_raw.jf_touch_button_64_by_64;
            $RESOURCE_ARRAY[1] = $androidResources.jf_raw.jf_touch_button_generic_action_64_by_64;
            $RESOURCE_ARRAY[2] = $androidResources.jf_raw.jf_touch_button_start_64_by_64;
            $RESOURCE_ARRAY[3] = $androidResources.jf_raw.jf_touch_button_up_arrow_64_by_64;
            $RESOURCE_ARRAY[4] = $androidResources.jf_raw.jf_touch_button_down_arrow_64_by_64;
            $RESOURCE_ARRAY[5] = $androidResources.jf_raw.jf_touch_button_turn_left_arrow_64_by_64;
            $RESOURCE_ARRAY[6] = $androidResources.jf_raw.jf_touch_button_turn_right_arrow_64_by_64;
            $RESOURCE_ARRAY[7] = $androidResources.jf_raw.jf_touch_button_strafe_left_arrow_64_by_64;
            $RESOURCE_ARRAY[8] = $androidResources.jf_raw.jf_touch_button_strafe_right_arrow_64_by_64;
        }
        {
            my $index = 0;
            loop (; ($index < $RESOURCE_ARRAY.elems); JR.inc('INT', $index, 1)) {
            $resourceUtil.addResource_2($RESOURCE_STRING_ARRAY[$index].jf_RESOURCE, JR.c('java::lang::Integer').valueOf_1($RESOURCE_ARRAY[$index]));
        }
        }
    }
}


JR.register('org::allbinary::android::input::motion::button::TouchButtonAndroidResources', org::allbinary::android::input::motion::button::TouchButtonAndroidResources);

