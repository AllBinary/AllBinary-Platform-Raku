# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_NoButtonsBuilder;

class org::allbinary::input::motion::button::NoButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NoButtonsBuilder or org::allbinary::input::motion::button::NoButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_NoButtonsBuilder;
        $jci_NoButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_NoButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_NoButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_NoButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
            return $list;
            CATCH { default {
                my $jcaughtN67831 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67831, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67831;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_LIST, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN67831);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::NoButtonsBuilder', org::allbinary::input::motion::button::NoButtonsBuilder);

