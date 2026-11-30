# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_CurrentlyPressedTouchButtonSingleton;
my $jsf_CurrentlyPressedTouchButtonSingleton__instance = Any;

class org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton is java::lang::Object {
    has $.jf_list is rw = Any;

    submethod TWEAK() { $jci_CurrentlyPressedTouchButtonSingleton or org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton.jclinit; }

    method jclinit() {
        return if $jci_CurrentlyPressedTouchButtonSingleton;
        $jci_CurrentlyPressedTouchButtonSingleton = True;
        $jsf_CurrentlyPressedTouchButtonSingleton__instance = JR.c('org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton').new.jinit_CurrentlyPressedTouchButtonSingleton_0();
    }
    method jsget_instance() is rw { $jci_CurrentlyPressedTouchButtonSingleton or org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton.jclinit; $jsf_CurrentlyPressedTouchButtonSingleton__instance }

    method initFields_CurrentlyPressedTouchButtonSingleton() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getInstance_0() {
        $jci_CurrentlyPressedTouchButtonSingleton or org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton.jclinit;
        return $jsf_CurrentlyPressedTouchButtonSingleton__instance;
    }
    method jinit_CurrentlyPressedTouchButtonSingleton_0() {
        self.jinit_Object_0();
        self.initFields_CurrentlyPressedTouchButtonSingleton();
        self;
    }
    method size_0() {
        return $!jf_list.size_0();
    }
    method removeAt_1($index is copy) {
        return $!jf_list.removeAt_1($index);
    }
    method remove_1($touchButtonInput is copy) {
        return $!jf_list.remove_1($touchButtonInput);
    }
    method get_1($index is copy) {
        return $!jf_list.jf_objectArray[$index];
    }
    method contains_1($touchButtonInput is copy) {
        return $!jf_list.contains_1($touchButtonInput);
    }
    method add_1($touchButtonInput is copy) {
        $!jf_list.add_1($touchButtonInput);
    }
}


JR.register('org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton', org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton);

