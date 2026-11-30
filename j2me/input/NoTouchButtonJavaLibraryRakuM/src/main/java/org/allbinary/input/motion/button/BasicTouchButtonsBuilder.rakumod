# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_BasicTouchButtonsBuilder;
my $jsf_BasicTouchButtonsBuilder__SINGLETON = Any;

class org::allbinary::input::motion::button::BasicTouchButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicTouchButtonsBuilder or org::allbinary::input::motion::button::BasicTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_BasicTouchButtonsBuilder;
        $jci_BasicTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
        $jsf_BasicTouchButtonsBuilder__SINGLETON = JR.c('org::allbinary::input::motion::button::BasicTouchButtonsBuilder').new.jinit_BasicTouchButtonsBuilder_0();
    }
    method jsget_SINGLETON() is rw { $jci_BasicTouchButtonsBuilder or org::allbinary::input::motion::button::BasicTouchButtonsBuilder.jclinit; $jsf_BasicTouchButtonsBuilder__SINGLETON }

    method initFields_BasicTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_BasicTouchButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_BasicTouchButtonsBuilder();
        self;
    }
    method getInstance_0() {
        $jci_BasicTouchButtonsBuilder or org::allbinary::input::motion::button::BasicTouchButtonsBuilder.jclinit;
        return $jsf_BasicTouchButtonsBuilder__SINGLETON;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_GET_LIST);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            return $list;
            CATCH { default {
                my $jcaughtN68040 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68040, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68040;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_LIST, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN68040);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::BasicTouchButtonsBuilder', org::allbinary::input::motion::button::BasicTouchButtonsBuilder);

