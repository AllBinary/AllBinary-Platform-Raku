# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformInputMappingFactory;
my $jsf_PlatformInputMappingFactory__instance = Any;

class org::allbinary::game::input::PlatformInputMappingFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_inputToGameKeyMapping is rw = Any;

    submethod TWEAK() { $jci_PlatformInputMappingFactory or org::allbinary::game::input::PlatformInputMappingFactory.jclinit; }

    method jclinit() {
        return if $jci_PlatformInputMappingFactory;
        $jci_PlatformInputMappingFactory = True;
        $jsf_PlatformInputMappingFactory__instance = JR.c('org::allbinary::game::input::PlatformInputMappingFactory').new.jinit_PlatformInputMappingFactory_0();
    }
    method jsget_instance() is rw { $jci_PlatformInputMappingFactory or org::allbinary::game::input::PlatformInputMappingFactory.jclinit; $jsf_PlatformInputMappingFactory__instance }

    method initFields_PlatformInputMappingFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_inputToGameKeyMapping = JR.c('org::allbinary::game::input::mapping::PersistentInputMapping').getNullInstance_0();
        self;
    }

    method jinit_PlatformInputMappingFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlatformInputMappingFactory();
        self;
    }
    method getInstance_0() {
        $jci_PlatformInputMappingFactory or org::allbinary::game::input::PlatformInputMappingFactory.jclinit;
        return $jsf_PlatformInputMappingFactory__instance;
    }
    method getPersistentInputMappingInstance_0() {
        {
            if ((JR.same($!jf_inputToGameKeyMapping, JR.c('org::allbinary::game::input::mapping::PersistentInputMapping').getNullInstance_0()))) {
                $!jf_inputToGameKeyMapping = JR.c('org::allbinary::game::input::MotionLaptopGameInputMapping').new.jinit_MotionLaptopGameInputMapping_0();
            }
            CATCH { default {
                my $jcaughtN68217 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68217, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68217;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
                } else {
                    JR.throw($jcaughtN68217);
                }
            } }
        }
        return $!jf_inputToGameKeyMapping;
    }
}


JR.register('org::allbinary::game::input::PlatformInputMappingFactory', org::allbinary::game::input::PlatformInputMappingFactory);

