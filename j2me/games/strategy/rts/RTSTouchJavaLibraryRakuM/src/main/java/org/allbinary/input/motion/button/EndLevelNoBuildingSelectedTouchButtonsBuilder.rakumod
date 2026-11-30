# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButtonsListBuilder;
my $jci_EndLevelNoBuildingSelectedTouchButtonsBuilder;

class org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder is org::allbinary::input::motion::button::TouchButtonsListBuilder {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_EndLevelNoBuildingSelectedTouchButtonsBuilder or org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder.jclinit; }

    method jclinit() {
        return if $jci_EndLevelNoBuildingSelectedTouchButtonsBuilder;
        $jci_EndLevelNoBuildingSelectedTouchButtonsBuilder = True;
        org::allbinary::input::motion::button::TouchButtonsListBuilder.jclinit;
    }

    method initFields_EndLevelNoBuildingSelectedTouchButtonsBuilder() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0() {
        self.jinit_TouchButtonsListBuilder_0();
        self.initFields_EndLevelNoBuildingSelectedTouchButtonsBuilder();
        self;
    }
    method getList_0() {
        {
            $!jf_logUtil.putF_3(self.jf_commonStrings.jf_START, self, self.jf_commonStrings.jf_CONSTRUCTOR);
            my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
            $list.addAllList_1(JR.c('org::allbinary::input::motion::button::BasicTouchButtonsBuilder').new.jinit_BasicTouchButtonsBuilder_0().getList_0());
            $list.addAllList_1(JR.c('org::allbinary::input::motion::button::BuildingScrollTouchButtonsBuilder').new.jinit_BuildingScrollTouchButtonsBuilder_0().getList_0());
            self.addList_1($list);
            return $list;
            CATCH { default {
                my $jcaughtN67952 = JR.caught($_);
                if (JR.instanceOf($jcaughtN67952, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN67952;
            $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_CONSTRUCTOR, $e);
            return JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().getImmutableInstance_0();
                } else {
                    JR.throw($jcaughtN67952);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder', org::allbinary::input::motion::button::EndLevelNoBuildingSelectedTouchButtonsBuilder);

