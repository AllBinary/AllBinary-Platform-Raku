# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::BaseTouchInput;
my $jci_TouchButtonsListBuilder;

class org::allbinary::input::motion::button::TouchButtonsListBuilder is org::allbinary::input::motion::button::BaseTouchInput {
    has $.jf_baseTouchInputList is rw = Any;

    submethod TWEAK() { $jci_TouchButtonsListBuilder or org::allbinary::input::motion::button::TouchButtonsListBuilder.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonsListBuilder;
        $jci_TouchButtonsListBuilder = True;
        org::allbinary::input::motion::button::BaseTouchInput.jclinit;
    }

    method initFields_TouchButtonsListBuilder() {
        $!jf_baseTouchInputList = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_TouchButtonsListBuilder_0() {
        self.jinit_BaseTouchInput_0();
        self.initFields_TouchButtonsListBuilder();
        self;
    }
    method addList_1($list is copy) {
        my $size = $!jf_baseTouchInputList.size_0();
        my $baseTouchInput = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $baseTouchInput = $!jf_baseTouchInputList.get_1($index);
            $list.addAllList_1($baseTouchInput.getList_0());
        }
        }
    }
    method add_1($baseTouchInput is copy) {
        $!jf_baseTouchInputList.add_1($baseTouchInput);
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonsListBuilder', org::allbinary::input::motion::button::TouchButtonsListBuilder);

