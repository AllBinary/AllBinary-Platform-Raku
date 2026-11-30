# Generated Code Do Not Modify
# package org.allbinary.graphics.color
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicColorFactory;
my $jsf_BasicColorFactory__instance = Any;

class org::allbinary::graphics::color::BasicColorFactory is java::lang::Object {
    has $.jf_NULL_COLOR is rw = Any;
    has $.jf_TAN is rw = Any;
    has $.jf_SKIN_PINK is rw = Any;
    has $.jf_RED is rw = Any;
    has $.jf_LIGHT_RED is rw = Any;
    has $.jf_DARK_GREEN is rw = Any;
    has $.jf_GREEN is rw = Any;
    has $.jf_LIGHT_GREEN is rw = Any;
    has $.jf_PURPLE is rw = Any;
    has $.jf_BLUE is rw = Any;
    has $.jf_LIGHT_BLUE is rw = Any;
    has $.jf_VERY_LIGHT_BLUE is rw = Any;
    has $.jf_PUCE is rw = Any;
    has $.jf_AQUA is rw = Any;
    has $.jf_YELLOW is rw = Any;
    has $.jf_PINK is rw = Any;
    has $.jf_BLACK is rw = Any;
    has $.jf_GREY is rw = Any;
    has $.jf_LIGHT_GREY is rw = Any;
    has $.jf_DARK_GREY is rw = Any;
    has $.jf_ORANGE is rw = Any;
    has $.jf_BROWN is rw = Any;
    has $.jf_WHITE is rw = Any;
    has $.jf_TRANSPARENT_COLOR is rw = Any;
    has $.jf_TRANSPARENT_GREY is rw = Any;
    has $.jf_TRANSPARENT_BLACK is rw = Any;
    has $.jf_TRANSPARENT_RED is rw = Any;
    has $.jf_CLEAR_COLOR is rw = Any;
    has $.jf_BORDER_COLOR is rw = Any;

    submethod TWEAK() { $jci_BasicColorFactory or org::allbinary::graphics::color::BasicColorFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicColorFactory;
        $jci_BasicColorFactory = True;
        $jsf_BasicColorFactory__instance = JR.c('org::allbinary::graphics::color::BasicColorFactory').new.jinit_BasicColorFactory_0();
    }
    method jsget_instance() is rw { $jci_BasicColorFactory or org::allbinary::graphics::color::BasicColorFactory.jclinit; $jsf_BasicColorFactory__instance }

    method initFields_BasicColorFactory() {
        $!jf_NULL_COLOR = self.createInstanceARGB_5(255, 255, 255, 255, 'null color');
        $!jf_TAN = self.createInstance_1(JR.i32(0xE9D8B5));
        $!jf_SKIN_PINK = self.createInstance_1(JR.i32(0xFDCECE));
        $!jf_RED = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0xFF0000), 'red');
        $!jf_LIGHT_RED = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0xFFA0A0), 'light red');
        $!jf_DARK_GREEN = self.createInstance_1(JR.i32(0x00FF00));
        $!jf_GREEN = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0x00DD00), 'green');
        $!jf_LIGHT_GREEN = self.createInstance_1(JR.i32(0x007700));
        $!jf_PURPLE = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0x400040), 'purple');
        $!jf_BLUE = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0x0000FF), 'blue');
        $!jf_LIGHT_BLUE = self.createInstance_1(JR.i32(0x00aaff));
        $!jf_VERY_LIGHT_BLUE = self.createInstance_1(JR.i32(0x000033));
        $!jf_PUCE = self.createInstance_1(JR.i32(0xFF00AA));
        $!jf_AQUA = self.createInstance_1(JR.i32(0x00FFFF));
        $!jf_YELLOW = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0xFFFF00), 'yellow');
        $!jf_PINK = self.createInstance_1(JR.i32(0xFF00FF));
        $!jf_BLACK = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0x000000), 'black');
        $!jf_GREY = self.createInstanceAN_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, JR.i32(0xAAAAAA), 'grey');
        $!jf_LIGHT_GREY = self.createInstance_1(JR.i32(0xC0C0C0));
        $!jf_DARK_GREY = self.createInstance_1(JR.i32(0x404040));
        $!jf_ORANGE = self.createInstance_1(JR.i32(0xe07718));
        $!jf_BROWN = self.createInstance_1(JR.i32(0x956B00));
        $!jf_WHITE = self.createInstance_1(JR.i32(0xFFFFFF));
        $!jf_TRANSPARENT_COLOR = self.createInstanceAN_3(JR.i32(0x00000000), JR.i32(0x000000), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_TRANSPARENT_GREY = self.createInstanceAN_3(JR.i32(0x52000000), JR.i32(0xECECEC), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_TRANSPARENT_BLACK = self.createInstanceAN_3(JR.i32(0x52000000), JR.i32(0x000000), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_TRANSPARENT_RED = self.createInstanceAN_3(JR.i32(0x52000000), JR.i32(0xFF0000), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $!jf_CLEAR_COLOR = $!jf_BLACK;
        $!jf_BORDER_COLOR = $!jf_WHITE;
        self;
    }

    method jinit_BasicColorFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicColorFactory();
        self;
    }
    method getInstance_0() {
        $jci_BasicColorFactory or org::allbinary::graphics::color::BasicColorFactory.jclinit;
        return $jsf_BasicColorFactory__instance;
    }
    method createInstance_1($value is copy) {
        return JR.c('org::allbinary::graphics::color::BasicColor').new.jinit_BasicColor_3(JR.c('org::allbinary::graphics::color::BasicColorUtil').getInstance_0().jf_ALPHA, $value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method createInstanceA_2($alphaValue is copy, $value is copy) {
        return JR.c('org::allbinary::graphics::color::BasicColor').new.jinit_BasicColor_3($alphaValue, $value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method createInstanceAN_3($alphaValue is copy, $value is copy, $name is copy) {
        return JR.c('org::allbinary::graphics::color::BasicColor').new.jinit_BasicColor_3($alphaValue, $value, $name);
    }
    method createInstanceARGB_5($alphaValue is copy, $r is copy, $g is copy, $b is copy, $name is copy) {
        my $ALPHA_MASK = JR.i32(0xFF000000);
        return JR.c('org::allbinary::graphics::color::BasicColor').new.jinit_BasicColor_3($alphaValue, JR.i32(JR.i32(JR.i32((((JR.shl($alphaValue, 24)) +& $ALPHA_MASK)) + (((JR.shl($r, 16)) +& JR.i32(0x00FF0000)))) + (((JR.shl($g, 8)) +& JR.i32(0x0000FF00)))) + (($b +& JR.i32(0x000000FF)))), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
}


JR.register('org::allbinary::graphics::color::BasicColorFactory', org::allbinary::graphics::color::BasicColorFactory);

