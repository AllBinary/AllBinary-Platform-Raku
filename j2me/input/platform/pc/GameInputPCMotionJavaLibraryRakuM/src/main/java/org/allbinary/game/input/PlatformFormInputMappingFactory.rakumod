# Generated Code Do Not Modify
# package org.allbinary.game.input
use v6.d;
need JR;
need java::lang::Object;
my $jci_PlatformFormInputMappingFactory;
my $jsf_PlatformFormInputMappingFactory__instance = Any;

class org::allbinary::game::input::PlatformFormInputMappingFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_inputToGameKeyMapping is rw = Any;

    submethod TWEAK() { $jci_PlatformFormInputMappingFactory or org::allbinary::game::input::PlatformFormInputMappingFactory.jclinit; }

    method jclinit() {
        return if $jci_PlatformFormInputMappingFactory;
        $jci_PlatformFormInputMappingFactory = True;
        $jsf_PlatformFormInputMappingFactory__instance = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method jsget_instance() is rw { $jci_PlatformFormInputMappingFactory or org::allbinary::game::input::PlatformFormInputMappingFactory.jclinit; $jsf_PlatformFormInputMappingFactory__instance }

    method initFields_PlatformFormInputMappingFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_inputToGameKeyMapping = JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').getNullInstance_0();
        self;
    }

    method jinit_PlatformFormInputMappingFactory_0() {
        self.jinit_Object_0();
        self.initFields_PlatformFormInputMappingFactory();
        self;
    }
    method getInstance_0() {
        $jci_PlatformFormInputMappingFactory or org::allbinary::game::input::PlatformFormInputMappingFactory.jclinit;
        if ((JR.same($jsf_PlatformFormInputMappingFactory__instance, JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT))) {
            $jsf_PlatformFormInputMappingFactory__instance = JR.c('org::allbinary::game::input::PlatformFormInputMappingFactory').new.jinit_PlatformFormInputMappingFactory_0();
        }
        return $jsf_PlatformFormInputMappingFactory__instance;
    }
    method getOrCreate_0() {
        {
            if ((JR.same($!jf_inputToGameKeyMapping, JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').getNullInstance_0()))) {
                my $pcKeyFactory = JR.c('org::allbinary::game::input::PCKeyFactory').getInstance_0();
                my $inputToGameKeyMapping = JR.c('org::allbinary::game::input::mapping::InputToGameKeyMapping').new.jinit_InputToGameKeyMapping_0();
                my $gameKeyFactory = JR.c('org::allbinary::game::input::GameKeyFactory').getInstance_0();
                my $basicTouchInputFactory = JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0();
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $pcKeyFactory.jf_DPAD_UP);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $pcKeyFactory.jf_DPAD_DOWN);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $pcKeyFactory.jf_DPAD_LEFT);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $pcKeyFactory.jf_DPAD_RIGHT);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_KEY_NUM1, $pcKeyFactory.jf_ENTER);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_UP, $basicTouchInputFactory.jf_UP);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_LEFT, $basicTouchInputFactory.jf_LEFT);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_RIGHT, $basicTouchInputFactory.jf_RIGHT);
                $inputToGameKeyMapping.add_2($gameKeyFactory.jf_DOWN, $basicTouchInputFactory.jf_DOWN);
                $!jf_inputToGameKeyMapping = $inputToGameKeyMapping;
            }
            CATCH { default {
                my $jcaughtN70455 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70455, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70455;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
                } else {
                    JR.throw($jcaughtN70455);
                }
            } }
        }
        return $!jf_inputToGameKeyMapping;
    }
}


JR.register('org::allbinary::game::input::PlatformFormInputMappingFactory', org::allbinary::game::input::PlatformFormInputMappingFactory);

