# Generated Code Do Not Modify
# package org.allbinary.game.ag.layer.hud.basic
use v6.d;
need JR;
need java::lang::Object;
my $jci_NumberStringHudFactory;
my $jsf_NumberStringHudFactory__instance = Any;

class org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory is java::lang::Object {
    has $.jf_NULL_NUMBER_STRING_HUD is rw = Any;

    submethod TWEAK() { $jci_NumberStringHudFactory or org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory.jclinit; }

    method jclinit() {
        return if $jci_NumberStringHudFactory;
        $jci_NumberStringHudFactory = True;
        $jsf_NumberStringHudFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0();
    }
    method jsget_instance() is rw { $jci_NumberStringHudFactory or org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory.jclinit; $jsf_NumberStringHudFactory__instance }

    method initFields_NumberStringHudFactory() {
        $!jf_NULL_NUMBER_STRING_HUD = self.createHud_0();
        self;
    }

    method jinit_NumberStringHudFactory_0() {
        self.jinit_Object_0();
        self.initFields_NumberStringHudFactory();
        self;
    }
    method getInstance_0() {
        $jci_NumberStringHudFactory or org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory.jclinit;
        if ((JR.same($jsf_NumberStringHudFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0()))) {
            $jsf_NumberStringHudFactory__instance = JR.c('org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory').new.jinit_NumberStringHudFactory_0();
        }
        return $jsf_NumberStringHudFactory__instance;
    }
    method createHud_0() {
        {
            return JR.c('org::allbinary::game::ag::layer::hud::basic::NumberStringHud').new.jinit_NumberStringHud_6(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, 9, JR.c('org::allbinary::game::graphics::hud::BasicHudFactory').getInstance_0().jf_ABSOLUTE, 1, 0, JR.c('org::allbinary::graphics::color::BasicColorFactory').getInstance_0().jf_NULL_COLOR);
            CATCH { default {
                my $jcaughtN69432 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69432, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69432;
            my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_CONSTRUCTOR, $e);
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN69432);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory', org::allbinary::game::ag::layer::hud::basic::NumberStringHudFactory);

