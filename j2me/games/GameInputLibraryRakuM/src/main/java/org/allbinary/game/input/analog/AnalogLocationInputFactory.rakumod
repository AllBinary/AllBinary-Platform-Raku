# Generated Code Do Not Modify
# package org.allbinary.game.input.analog
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnalogLocationInputFactory;
my $jsf_AnalogLocationInputFactory__instance = Any;

class org::allbinary::game::input::analog::AnalogLocationInputFactory is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_AnalogLocationInputFactory or org::allbinary::game::input::analog::AnalogLocationInputFactory.jclinit; }

    method jclinit() {
        return if $jci_AnalogLocationInputFactory;
        $jci_AnalogLocationInputFactory = True;
        $jsf_AnalogLocationInputFactory__instance = JR.c('org::allbinary::game::input::analog::AnalogLocationInputFactory').new.jinit_AnalogLocationInputFactory_0();
    }
    method jsget_instance() is rw { $jci_AnalogLocationInputFactory or org::allbinary::game::input::analog::AnalogLocationInputFactory.jclinit; $jsf_AnalogLocationInputFactory__instance }

    method initFields_AnalogLocationInputFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_AnalogLocationInputFactory or org::allbinary::game::input::analog::AnalogLocationInputFactory.jclinit;
        return $jsf_AnalogLocationInputFactory__instance;
    }
    method jinit_AnalogLocationInputFactory_0() {
        self.jinit_Object_0();
        self.initFields_AnalogLocationInputFactory();
        self;
    }
    method addPlayer_1($playerInputId is copy) {
        my $analogLocationInput = JR.c('org::allbinary::game::input::analog::AnalogLocationInput').jsget_NULL_ANALOG_LOCATION_INPUT;
        if (($playerInputId < $!jf_list.size_0())) {
            $analogLocationInput = $!jf_list.get_1($playerInputId);
        }
        if ((JR.same($analogLocationInput, JR.c('org::allbinary::game::input::analog::AnalogLocationInput').jsget_NULL_ANALOG_LOCATION_INPUT))) {
            $analogLocationInput = JR.c('org::allbinary::game::input::analog::AnalogLocationInput').new.jinit_AnalogLocationInput_1($playerInputId);
            $!jf_list.add_1($analogLocationInput);
        }
    }
    method getInstanceForPlayer_1($playerInputId is copy) {
        return $!jf_list.get_1($playerInputId);
    }
    method getList_0() {
        return $!jf_list;
    }
}


JR.register('org::allbinary::game::input::analog::AnalogLocationInputFactory', org::allbinary::game::input::analog::AnalogLocationInputFactory);

