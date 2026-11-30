# Generated Code Do Not Modify
# package org.allbinary.game.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InGameOptionsFormFactory;
my $jsf_InGameOptionsFormFactory__instance = Any;

class org::allbinary::game::configuration::InGameOptionsFormFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_SINGLETON is rw = Any;

    submethod TWEAK() { $jci_InGameOptionsFormFactory or org::allbinary::game::configuration::InGameOptionsFormFactory.jclinit; }

    method jclinit() {
        return if $jci_InGameOptionsFormFactory;
        $jci_InGameOptionsFormFactory = True;
        $jsf_InGameOptionsFormFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_InGameOptionsFormFactory or org::allbinary::game::configuration::InGameOptionsFormFactory.jclinit; $jsf_InGameOptionsFormFactory__instance }

    method initFields_InGameOptionsFormFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_SINGLETON = JR.c('org::allbinary::graphics::displayable::screen::CommandForm').getNullCommandForm_0();
        self;
    }

    method jinit_InGameOptionsFormFactory_0() {
        self.jinit_Object_0();
        self.initFields_InGameOptionsFormFactory();
        self;
    }
    method getInstance_0() {
        $jci_InGameOptionsFormFactory or org::allbinary::game::configuration::InGameOptionsFormFactory.jclinit;
        if ((JR.same($jsf_InGameOptionsFormFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_InGameOptionsFormFactory__instance = JR.c('org::allbinary::game::configuration::InGameOptionsFormFactory').new.jinit_InGameOptionsFormFactory_0();
        }
        return $jsf_InGameOptionsFormFactory__instance;
    }
    method init_5($commandListener is copy, $initInterface is copy, $title is copy, $backgrounBasicColor is copy, $foregroundBasicColor is copy) {
        {
            if ((JR.same($!jf_SINGLETON, JR.c('org::allbinary::graphics::displayable::screen::CommandForm').getNullCommandForm_0()))) {
                $initInterface.init_0();
                $!jf_SINGLETON = JR.c('org::allbinary::game::configuration::InGameOptionsForm').new.jinit_InGameOptionsForm_4($commandListener, $title, $backgrounBasicColor, $foregroundBasicColor);
            }
            CATCH { default {
                my $jcaughtN75710 = JR.caught($_);
                if (JR.instanceOf($jcaughtN75710, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN75710;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_INIT, $e);
                } else {
                    JR.throw($jcaughtN75710);
                }
            } }
        }
    }
    method get_0() {
        return $!jf_SINGLETON;
    }
}


JR.register('org::allbinary::game::configuration::InGameOptionsFormFactory', org::allbinary::game::configuration::InGameOptionsFormFactory);

