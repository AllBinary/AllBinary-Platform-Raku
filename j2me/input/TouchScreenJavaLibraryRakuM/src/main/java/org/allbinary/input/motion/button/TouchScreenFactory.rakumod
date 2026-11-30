# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchScreenFactory;
my $jsf_TouchScreenFactory__SINGLETON = Any;

class org::allbinary::input::motion::button::TouchScreenFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_touch is rw = False;
    has $.jf_multiTouch is rw = False;
    has $.jf_multiTouchDistinct is rw = False;
    has $.jf_touchScreenType is rw = Any;

    submethod TWEAK() { $jci_TouchScreenFactory or org::allbinary::input::motion::button::TouchScreenFactory.jclinit; }

    method jclinit() {
        return if $jci_TouchScreenFactory;
        $jci_TouchScreenFactory = True;
        $jsf_TouchScreenFactory__SINGLETON = JR.c('org::allbinary::input::motion::button::TouchScreenFactory').new.jinit_TouchScreenFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_TouchScreenFactory or org::allbinary::input::motion::button::TouchScreenFactory.jclinit; $jsf_TouchScreenFactory__SINGLETON }

    method initFields_TouchScreenFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_touchScreenType = JR.c('org::allbinary::input::motion::button::TouchScreenTypesFactory').getInstance_0().jf_NOTOUCH;
        self;
    }
    method jinit_TouchScreenFactory_0() {
        self.jinit_Object_0();
        self.initFields_TouchScreenFactory();
        {
            self.setTouch_1(True);
            self.setMultiTouch_1(False);
            CATCH { default {
                my $jcaughtN67752 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67752, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67752;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, $jsf_TouchScreenFactory__SINGLETON, $commonStrings.jf_GET_INSTANCE, $e);
                } else {
                    JR.throw($jcaughtN67752);
                }
            } }
        }
        self;
    }
    method getInstance_0() {
        $jci_TouchScreenFactory or org::allbinary::input::motion::button::TouchScreenFactory.jclinit;
        return $jsf_TouchScreenFactory__SINGLETON;
    }
    method setMultiTouch_1($multiTouch is copy) {
        $!jf_multiTouch = $multiTouch;
    }
    method isMultiTouch_0() {
        return $!jf_multiTouch;
    }
    method setTouch_1($touch is copy) {
        $!jf_touch = $touch;
    }
    method isTouch_0() {
        return $!jf_touch;
    }
    method setMultiTouchDistinct_1($multiTouchDistinct is copy) {
        $!jf_multiTouchDistinct = $multiTouchDistinct;
    }
    method isMultiTouchDistinct_0() {
        return $!jf_multiTouchDistinct;
    }
    method setTouchScreenType_1($touchScreenType is copy) {
        $!jf_touchScreenType = $touchScreenType;
    }
    method getTouchScreenType_0() {
        return $!jf_touchScreenType;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('TouchScreen: ');
        $stringBuffer.appendboolean_1(self.isTouch_0());
        $stringBuffer.append_1(' MultiTouch: ');
        $stringBuffer.appendboolean_1(self.isMultiTouch_0());
        $stringBuffer.append_1(' Distinct MultiTouch: ');
        $stringBuffer.appendboolean_1(self.isMultiTouchDistinct_0());
        $stringBuffer.append_1(' TouchScreenType: ');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1(self.getTouchScreenType_0()));
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::motion::button::TouchScreenFactory', org::allbinary::input::motion::button::TouchScreenFactory);

