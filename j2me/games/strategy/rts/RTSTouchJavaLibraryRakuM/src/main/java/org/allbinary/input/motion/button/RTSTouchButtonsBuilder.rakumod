# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_RTSTouchButtonsBuilder;

class org::allbinary::input::motion::button::RTSTouchButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_RTSTouchButtonsBuilder or org::allbinary::input::motion::button::RTSTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_RTSTouchButtonsBuilder;
        $jci_RTSTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_RTSTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_RTSTouchButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_RTSTouchButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.addAllList_1(JR.c('org::allbinary::input::motion::button::BasicTouchButtonsBuilder').new.jinit_BasicTouchButtonsBuilder_0().getList_0());
            $list.addAllList_1(JR.c('org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder').new.jinit_BuildingScrollTouchButtonsBuilder_0().getList_0());
            $list.addAllList_1(JR.c('org::allbinary::input::motion::button::UpgradeDowngradeTouchButtonsBuilder').new.jinit_UpgradeDowngradeTouchButtonsBuilder_0().getList_0());
            return $list;
            CATCH { default {
                my $jcaughtN67946 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67946, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67946;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN67946);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::RTSTouchButtonsBuilder', org::allbinary::input::motion::button::RTSTouchButtonsBuilder);

