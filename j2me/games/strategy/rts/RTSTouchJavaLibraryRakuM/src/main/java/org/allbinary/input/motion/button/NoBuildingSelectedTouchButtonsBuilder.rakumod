# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_NoBuildingSelectedTouchButtonsBuilder;

class org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_NoBuildingSelectedTouchButtonsBuilder or org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_NoBuildingSelectedTouchButtonsBuilder;
        $jci_NoBuildingSelectedTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_NoBuildingSelectedTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_NoBuildingSelectedTouchButtonsBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_NoBuildingSelectedTouchButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.addAllList_1(JR.c('org::allbinary::input::motion::button::BasicTouchButtonsBuilder').new.jinit_BasicTouchButtonsBuilder_0().getList_0());
            $list.addAllList_1(JR.c('org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder').new.jinit_BuildingScrollTouchButtonsBuilder_0().getList_0());
            return $list;
            CATCH { default {
                my $jcaughtN67927 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67927, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67927;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN67927);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder', org::allbinary::input::motion::button::NoBuildingSelectedTouchButtonsBuilder);

