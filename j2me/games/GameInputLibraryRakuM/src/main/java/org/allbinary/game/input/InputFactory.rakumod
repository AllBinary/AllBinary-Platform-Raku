# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputFactory;
my $jsf_InputFactory__instance = Any;

class org::allbinary::game::input::InputFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_KEY_CODE_LABEL is rw = Any;
    has $.jf_DEVICE_ID_LABEL is rw = Any;
    has $.jf_MAX is rw = 0;
    has $.jf_inputIntegerArray is rw = Any;
    has $.jf_NO_INPUT is rw = Any;

    submethod TWEAK() { $jci_InputFactory or org::allbinary::game::input::InputFactory.jclinit; }

    method jclinit() {
        return if $jci_InputFactory;
        $jci_InputFactory = True;
        $jsf_InputFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_InputFactory or org::allbinary::game::input::InputFactory.jclinit; $jsf_InputFactory__instance }

    method initFields_InputFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_KEY_CODE_LABEL = 'KeyCode: ';
        $!jf_DEVICE_ID_LABEL = 'DeviceId: ';
        $!jf_MAX = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0().getMin_0();
        $!jf_inputIntegerArray = JR.newArray($!jf_MAX, Any);
        $!jf_NO_INPUT = JR.c('org::allbinary::game::input::Input').new.jinit_Input_2(0, $!jf_commonStrings.jf_UNKNOWN);
        self;
    }
    method getInstance_0() {
        $jci_InputFactory or org::allbinary::game::input::InputFactory.jclinit;
        if ((JR.same($jsf_InputFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_InputFactory__instance = JR.c('org::allbinary::game::input::InputFactory').new.jinit_InputFactory_0();
        }
        return $jsf_InputFactory__instance;
    }
    method jinit_InputFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputFactory();
        my $size = $!jf_inputIntegerArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $!jf_inputIntegerArray[$index] = $!jf_NO_INPUT;
        }
        }
        self;
    }
    method add_2($id is copy, $input is copy) {
        $!jf_inputIntegerArray[$id] = $input;
    }
    method getInstanceById_1($id is copy) {
        if (($id < 0)) {
            $id = JR.i32(-$id);
        }
        if (($id > $!jf_inputIntegerArray.elems)) {
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Warning id: ').appendint_1($id).toString_0(), self, $!jf_commonStrings.jf_GET_INSTANCE);
            return $!jf_NO_INPUT;
        }
        return $!jf_inputIntegerArray[$id];
    }
}


JR.register('org::allbinary::game::input::InputFactory', org::allbinary::game::input::InputFactory);

