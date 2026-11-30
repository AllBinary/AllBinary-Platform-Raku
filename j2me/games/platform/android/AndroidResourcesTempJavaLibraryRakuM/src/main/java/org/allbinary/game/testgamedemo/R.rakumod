# Generated Code Do Not Modify
# package org.allbinary.game.testgamedemo
use v6.d;
need JR;
need java::lang::Object;
my $jci_R;
my $jci_R_attr;
my $jci_R_drawable;
my $jci_R_id;
my $jsf_R_id__custom_web_view = JR.i32(0x7f050000);
my $jsf_R_id__ad_area_bottom = JR.i32(0x7f060002);
my $jsf_R_id__ad_area_left = JR.i32(0x7f060003);
my $jsf_R_id__ad_area_right = JR.i32(0x7f060004);
my $jsf_R_id__ad_area_top = JR.i32(0x7f060001);
my $jci_R_layout;
my $jsf_R_layout__webview_layout = JR.i32(0x7f020000);
my $jci_R_raw;
my $jsf_R_raw__about = JR.i32(0x7f030000);
my $jsf_R_raw__privacy_policy = JR.i32(0x7f030001);
my $jsf_R_raw__error = JR.i32(0x7f040000);
my $jsf_R_raw__licenseinitdata = JR.i32(0x7f040001);
my $jsf_R_raw__partner = JR.i32(0x7f040002);
my $jsf_R_raw__select = JR.i32(0x7f040003);
my $jsf_R_raw__test = JR.i32(0x7f040004);
my $jsf_R_raw__testgamedemo_wait_256_by_256 = JR.i32(0x7f040005);
my $jsf_R_raw__touch_button_128_by_128 = JR.i32(0x7f040026);
my $jsf_R_raw__touch_button_64_by_64 = JR.i32(0x7f040027);
my $jsf_R_raw__touch_button_down_arrow_128_by_128 = JR.i32(0x7f04002a);
my $jsf_R_raw__touch_button_down_arrow_64_by_64 = JR.i32(0x7f04002b);
my $jsf_R_raw__touch_button_generic_action_128_by_128 = JR.i32(0x7f04002c);
my $jsf_R_raw__touch_button_generic_action_64_by_64 = JR.i32(0x7f04002d);
my $jsf_R_raw__touch_button_start_128_by_128 = JR.i32(0x7f040038);
my $jsf_R_raw__touch_button_start_64_by_64 = JR.i32(0x7f040039);
my $jsf_R_raw__touch_button_strafe_left_arrow_128_by_128 = JR.i32(0x7f04003a);
my $jsf_R_raw__touch_button_strafe_left_arrow_64_by_64 = JR.i32(0x7f04003b);
my $jsf_R_raw__touch_button_strafe_right_arrow_128_by_128 = JR.i32(0x7f04003c);
my $jsf_R_raw__touch_button_strafe_right_arrow_64_by_64 = JR.i32(0x7f04003d);
my $jsf_R_raw__touch_button_turn_left_arrow_128_by_128 = JR.i32(0x7f04003e);
my $jsf_R_raw__touch_button_turn_left_arrow_64_by_64 = JR.i32(0x7f04003f);
my $jsf_R_raw__touch_button_turn_right_arrow_128_by_128 = JR.i32(0x7f040040);
my $jsf_R_raw__touch_button_turn_right_arrow_64_by_64 = JR.i32(0x7f040041);
my $jsf_R_raw__touch_button_up_arrow_128_by_128 = JR.i32(0x7f040042);
my $jsf_R_raw__touch_button_up_arrow_64_by_64 = JR.i32(0x7f040043);
my $jsf_R_raw__ouya_a = JR.i32(0x7f040012);
my $jsf_R_raw__ouya_o = JR.i32(0x7f040014);
my $jsf_R_raw__ouya_u = JR.i32(0x7f040015);
my $jsf_R_raw__ouya_y = JR.i32(0x7f040016);
my $jsf_R_raw__ouya_key = JR.i32(0x7f040013);
my $jsf_R_raw__google_key = JR.i32(0x7f040013);
my $jci_R_string;
my $jsf_R_string__progressbar_in_title_string = JR.i32(0x7f050001);

class org::allbinary::game::testgamedemo::R is java::lang::Object {

    submethod TWEAK() { $jci_R or org::allbinary::game::testgamedemo::R.jclinit; }

    method jclinit() {
        return if $jci_R;
        $jci_R = True;
    }

    method initFields_R() {
        self;
    }

    method jinit_R_0() {
        self.jinit_Object_0();
        self.initFields_R();
        self;
    }
}

class org::allbinary::game::testgamedemo::R_attr is java::lang::Object {

    submethod TWEAK() { $jci_R_attr or org::allbinary::game::testgamedemo::R_attr.jclinit; }

    method jclinit() {
        return if $jci_R_attr;
        $jci_R_attr = True;
    }

    method initFields_R_attr() {
        self;
    }

    method jinit_R_attr_0() {
        self.jinit_Object_0();
        self.initFields_R_attr();
        self;
    }
}

class org::allbinary::game::testgamedemo::R_drawable is java::lang::Object {

    submethod TWEAK() { $jci_R_drawable or org::allbinary::game::testgamedemo::R_drawable.jclinit; }

    method jclinit() {
        return if $jci_R_drawable;
        $jci_R_drawable = True;
    }

    method initFields_R_drawable() {
        self;
    }

    method jinit_R_drawable_0() {
        self.jinit_Object_0();
        self.initFields_R_drawable();
        self;
    }
}

class org::allbinary::game::testgamedemo::R_id is java::lang::Object {

    submethod TWEAK() { $jci_R_id or org::allbinary::game::testgamedemo::R_id.jclinit; }

    method jclinit() {
        return if $jci_R_id;
        $jci_R_id = True;
    }
    method jsget_custom_web_view() is rw { $jci_R_id or org::allbinary::game::testgamedemo::R_id.jclinit; $jsf_R_id__custom_web_view }
    method jsget_ad_area_bottom() is rw { $jci_R_id or org::allbinary::game::testgamedemo::R_id.jclinit; $jsf_R_id__ad_area_bottom }
    method jsget_ad_area_left() is rw { $jci_R_id or org::allbinary::game::testgamedemo::R_id.jclinit; $jsf_R_id__ad_area_left }
    method jsget_ad_area_right() is rw { $jci_R_id or org::allbinary::game::testgamedemo::R_id.jclinit; $jsf_R_id__ad_area_right }
    method jsget_ad_area_top() is rw { $jci_R_id or org::allbinary::game::testgamedemo::R_id.jclinit; $jsf_R_id__ad_area_top }

    method initFields_R_id() {
        self;
    }

    method jinit_R_id_0() {
        self.jinit_Object_0();
        self.initFields_R_id();
        self;
    }
}

class org::allbinary::game::testgamedemo::R_layout is java::lang::Object {

    submethod TWEAK() { $jci_R_layout or org::allbinary::game::testgamedemo::R_layout.jclinit; }

    method jclinit() {
        return if $jci_R_layout;
        $jci_R_layout = True;
    }
    method jsget_webview_layout() is rw { $jci_R_layout or org::allbinary::game::testgamedemo::R_layout.jclinit; $jsf_R_layout__webview_layout }

    method initFields_R_layout() {
        self;
    }

    method jinit_R_layout_0() {
        self.jinit_Object_0();
        self.initFields_R_layout();
        self;
    }
}

class org::allbinary::game::testgamedemo::R_raw is java::lang::Object {

    submethod TWEAK() { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; }

    method jclinit() {
        return if $jci_R_raw;
        $jci_R_raw = True;
    }
    method jsget_about() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__about }
    method jsget_privacy_policy() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__privacy_policy }
    method jsget_error() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__error }
    method jsget_licenseinitdata() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__licenseinitdata }
    method jsget_partner() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__partner }
    method jsget_select() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__select }
    method jsget_test() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__test }
    method jsget_testgamedemo_wait_256_by_256() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__testgamedemo_wait_256_by_256 }
    method jsget_touch_button_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_128_by_128 }
    method jsget_touch_button_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_64_by_64 }
    method jsget_touch_button_down_arrow_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_down_arrow_128_by_128 }
    method jsget_touch_button_down_arrow_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_down_arrow_64_by_64 }
    method jsget_touch_button_generic_action_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_generic_action_128_by_128 }
    method jsget_touch_button_generic_action_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_generic_action_64_by_64 }
    method jsget_touch_button_start_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_start_128_by_128 }
    method jsget_touch_button_start_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_start_64_by_64 }
    method jsget_touch_button_strafe_left_arrow_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_strafe_left_arrow_128_by_128 }
    method jsget_touch_button_strafe_left_arrow_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_strafe_left_arrow_64_by_64 }
    method jsget_touch_button_strafe_right_arrow_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_strafe_right_arrow_128_by_128 }
    method jsget_touch_button_strafe_right_arrow_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_strafe_right_arrow_64_by_64 }
    method jsget_touch_button_turn_left_arrow_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_turn_left_arrow_128_by_128 }
    method jsget_touch_button_turn_left_arrow_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_turn_left_arrow_64_by_64 }
    method jsget_touch_button_turn_right_arrow_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_turn_right_arrow_128_by_128 }
    method jsget_touch_button_turn_right_arrow_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_turn_right_arrow_64_by_64 }
    method jsget_touch_button_up_arrow_128_by_128() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_up_arrow_128_by_128 }
    method jsget_touch_button_up_arrow_64_by_64() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__touch_button_up_arrow_64_by_64 }
    method jsget_ouya_a() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__ouya_a }
    method jsget_ouya_o() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__ouya_o }
    method jsget_ouya_u() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__ouya_u }
    method jsget_ouya_y() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__ouya_y }
    method jsget_ouya_key() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__ouya_key }
    method jsget_google_key() is rw { $jci_R_raw or org::allbinary::game::testgamedemo::R_raw.jclinit; $jsf_R_raw__google_key }

    method initFields_R_raw() {
        self;
    }

    method jinit_R_raw_0() {
        self.jinit_Object_0();
        self.initFields_R_raw();
        self;
    }
}

class org::allbinary::game::testgamedemo::R_string is java::lang::Object {

    submethod TWEAK() { $jci_R_string or org::allbinary::game::testgamedemo::R_string.jclinit; }

    method jclinit() {
        return if $jci_R_string;
        $jci_R_string = True;
    }
    method jsget_progressbar_in_title_string() is rw { $jci_R_string or org::allbinary::game::testgamedemo::R_string.jclinit; $jsf_R_string__progressbar_in_title_string }

    method initFields_R_string() {
        self;
    }

    method jinit_R_string_0() {
        self.jinit_Object_0();
        self.initFields_R_string();
        self;
    }
}


JR.register('org::allbinary::game::testgamedemo::R', org::allbinary::game::testgamedemo::R);
JR.register('org::allbinary::game::testgamedemo::R_attr', org::allbinary::game::testgamedemo::R_attr);
JR.register('org::allbinary::game::testgamedemo::R_drawable', org::allbinary::game::testgamedemo::R_drawable);
JR.register('org::allbinary::game::testgamedemo::R_id', org::allbinary::game::testgamedemo::R_id);
JR.register('org::allbinary::game::testgamedemo::R_layout', org::allbinary::game::testgamedemo::R_layout);
JR.register('org::allbinary::game::testgamedemo::R_raw', org::allbinary::game::testgamedemo::R_raw);
JR.register('org::allbinary::game::testgamedemo::R_string', org::allbinary::game::testgamedemo::R_string);

