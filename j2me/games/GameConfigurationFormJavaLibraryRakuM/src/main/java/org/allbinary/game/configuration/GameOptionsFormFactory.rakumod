# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_GameOptionsFormFactory;
my $jsf_GameOptionsFormFactory__instance = Any;

class org::allbinary::game::configuration::GameOptionsFormFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_GameOptionsFormFactory or org::allbinary::game::configuration::GameOptionsFormFactory.jclinit; }

    method jclinit() {
        return if $jci_GameOptionsFormFactory;
        $jci_GameOptionsFormFactory = True;
        $jsf_GameOptionsFormFactory__instance = JR.c('org::allbinary::game::configuration::GameOptionsFormFactory').new.jinit_GameOptionsFormFactory_0();
    }
    method jsget_instance() is rw { $jci_GameOptionsFormFactory or org::allbinary::game::configuration::GameOptionsFormFactory.jclinit; $jsf_GameOptionsFormFactory__instance }

    method initFields_GameOptionsFormFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GameOptionsFormFactory_0() {
        self.jinit_Object_0();
        self.initFields_GameOptionsFormFactory();
        self;
    }
    method getInstance_0() {
        $jci_GameOptionsFormFactory or org::allbinary::game::configuration::GameOptionsFormFactory.jclinit;
        return $jsf_GameOptionsFormFactory__instance;
    }
    method init_4($commandListener is copy, $title is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        {
            return JR.c('org::allbinary::game::configuration::GameOptionsForm').new.jinit_GameOptionsForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
            CATCH { default {
                my $jcaughtN75231 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75231, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75231;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_INIT, $e);
            return JR.c('org::allbinary::graphics::displayable::screen::CommandForm').getNullCommandForm_0();
                } else {
                    JR.throw($jcaughtN75231);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::configuration::GameOptionsFormFactory', org::allbinary::game::configuration::GameOptionsFormFactory);

