# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton;
my $jci_CurrentlyPressedTouchButtonSingletonDebug;
my $jsf_CurrentlyPressedTouchButtonSingletonDebug__instanceC = Any;

class org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug is org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton {
    has $.jf_string is rw = Any;
    has $.jf_listString is rw = Any;
    has $.jf_appendText is rw = Any;
    has $.jf_PRESSED_AND_FIRED is rw = Any;
    has $.jf_PRESSED_AND_NOT_FIRED is rw = Any;
    has $.jf_ASSOCIATED_RELEASED_AND_FIRED is rw = Any;
    has $.jf_RELEASED_AND_FIRED is rw = Any;
    has $.jf_RELEASED_AND_FIRED_2 is rw = Any;
    has $.jf_RELEASED_AND_NOT_FIRED is rw = Any;

    submethod TWEAK() { $jci_CurrentlyPressedTouchButtonSingletonDebug or org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug.jclinit; }

    method jclinit() {
        return if $jci_CurrentlyPressedTouchButtonSingletonDebug;
        $jci_CurrentlyPressedTouchButtonSingletonDebug = True;
        org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton.jclinit;
        $jsf_CurrentlyPressedTouchButtonSingletonDebug__instanceC = JR.c('org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug').new.jinit_CurrentlyPressedTouchButtonSingletonDebug_0();
    }
    method jsget_instanceC() is rw { $jci_CurrentlyPressedTouchButtonSingletonDebug or org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug.jclinit; $jsf_CurrentlyPressedTouchButtonSingletonDebug__instanceC }

    method initFields_CurrentlyPressedTouchButtonSingletonDebug() {
        $!jf_string = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_listString = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_appendText = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_PRESSED_AND_FIRED = 'pressed & fired';
        $!jf_PRESSED_AND_NOT_FIRED = 'pressed in button but not fired';
        $!jf_ASSOCIATED_RELEASED_AND_FIRED = 'assoc. rel & fired';
        $!jf_RELEASED_AND_FIRED = 'rel & fired 1';
        $!jf_RELEASED_AND_FIRED_2 = 'rel & fired 2';
        $!jf_RELEASED_AND_NOT_FIRED = 'rel & not fired';
        self;
    }

    method jinit_CurrentlyPressedTouchButtonSingletonDebug_0() {
        self.jinit_CurrentlyPressedTouchButtonSingleton_0();
        self.initFields_CurrentlyPressedTouchButtonSingletonDebug();
        self;
    }
    method getInstance_0() {
        $jci_CurrentlyPressedTouchButtonSingletonDebug or org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug.jclinit;
        return $jsf_CurrentlyPressedTouchButtonSingletonDebug__instanceC;
    }
    method appendTouchButtonInput_2($append is copy, $touchButtonInput is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($touchButtonInput.toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
        $stringBuffer.append_1($append);
        $!jf_appendText = $stringBuffer.toString_0();
        $!jf_string = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_listString).append_1($!jf_appendText).toString_0();
    }
    method append_1($append is copy) {
        $!jf_appendText = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_appendText).append_1($append).toString_0();
        $!jf_string = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_listString).append_1($!jf_appendText).toString_0();
    }
    method clearLog_2($x is copy, $y is copy) {
        $!jf_appendText = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1(JR.c('org::allbinary::graphics::GPoint').toStringStatic_3($x, $y, 0)).append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE).toString_0();
        $!jf_string = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_listString).append_1($!jf_appendText).toString_0();
    }
    method releaseAndNotFired_0() {
        self.append_1($!jf_RELEASED_AND_NOT_FIRED);
    }
    method releaseAndFired_1($touchButtonInput is copy) {
        self.appendTouchButtonInput_2($!jf_RELEASED_AND_FIRED, $touchButtonInput);
    }
    method releaseAndFired2_1($touchButtonInput is copy) {
        self.appendTouchButtonInput_2($!jf_RELEASED_AND_FIRED_2, $touchButtonInput);
    }
    method releaseAndFiredAssociated_1($touchButtonInput is copy) {
        self.appendTouchButtonInput_2($!jf_ASSOCIATED_RELEASED_AND_FIRED, $touchButtonInput);
    }
    method pressedAndFired_1($touchButtonInput is copy) {
        self.appendTouchButtonInput_2($!jf_PRESSED_AND_FIRED, $touchButtonInput);
    }
    method pressedAndNotFired_1($touchButtonInput is copy) {
        self.appendTouchButtonInput_2($!jf_PRESSED_AND_NOT_FIRED, $touchButtonInput);
    }
    method removeAt_1($index is copy) {
        my $touchButtonInput = self.org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton::removeAt_1($index);
        $!jf_listString = self.jf_list.toString_0();
        $!jf_string = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_listString).append_1($!jf_appendText).toString_0();
        return $touchButtonInput;
    }
    method remove_1($touchButtonInput is copy) {
        my $isRemoved = self.org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton::remove_1($touchButtonInput);
        $!jf_listString = self.jf_list.toString_0();
        $!jf_string = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_listString).append_1($!jf_appendText).toString_0();
        return $isRemoved;
    }
    method add_1($touchButtonInput is copy) {
        self.org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingleton::add_1($touchButtonInput);
        $!jf_listString = self.jf_list.toString_0();
        $!jf_string = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_listString).append_1($!jf_appendText).toString_0();
    }
    method toString_0() {
        return $!jf_string;
    }
}


JR.register('org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug', org::allbinary::input::motion::button::CurrentlyPressedTouchButtonSingletonDebug);

