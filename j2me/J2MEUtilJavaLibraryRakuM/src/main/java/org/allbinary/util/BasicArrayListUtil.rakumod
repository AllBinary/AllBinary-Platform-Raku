# Generated Code Do Not Modify
# package org.allbinary.util
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicArrayListUtil;
my $jsf_BasicArrayListUtil__instance = Any;

class org::allbinary::util::BasicArrayListUtil is java::lang::Object {
    has $.jf_NULL_ARRAY_OF_ARRAY is rw = Any;
    has $.jf_myRandomFactory is rw = Any;
    has $.jf_immutableInstance is rw = Any;

    submethod TWEAK() { $jci_BasicArrayListUtil or org::allbinary::util::BasicArrayListUtil.jclinit; }

    method jclinit() {
        return if $jci_BasicArrayListUtil;
        $jci_BasicArrayListUtil = True;
        $jsf_BasicArrayListUtil__instance = JR.c('org::allbinary::util::BasicArrayListUtil').new.jinit_BasicArrayListUtil_0();
    }
    method jsget_instance() is rw { $jci_BasicArrayListUtil or org::allbinary::util::BasicArrayListUtil.jclinit; $jsf_BasicArrayListUtil__instance }

    method initFields_BasicArrayListUtil() {
        $!jf_NULL_ARRAY_OF_ARRAY = JR.newArray2(0, 0, Any);
        $!jf_myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        $!jf_immutableInstance = JR.c('org::allbinary::util::ImmutableBasicArrayList').new.jinit_ImmutableBasicArrayList_2('Immutable', 0);
        self;
    }

    method jinit_BasicArrayListUtil_0() {
        self.jinit_Object_0();
        self.initFields_BasicArrayListUtil();
        self;
    }
    method getInstance_0() {
        $jci_BasicArrayListUtil or org::allbinary::util::BasicArrayListUtil.jclinit;
        return $jsf_BasicArrayListUtil__instance;
    }
    method getRandom_1($list is copy) {
        my $i_random = self.getRandomIndex_1($list);
        return $list.jf_objectArray[$i_random];
    }
    method getRandomIndex_1($list is copy) {
        return $!jf_myRandomFactory.getAbsoluteNextInt_1($list.size_0());
    }
    method reverse_1($list is copy) {
        my $lastMinusOneIndex = JR.i32($list.size_0() - 2);
        my $temp = Any;
        my $size = JR.idiv($lastMinusOneIndex, 2);
        my $secondSwapIndex = 0;
        {
            my $index = 0;
            loop (; ($index <= $size); JR.inc('INT', $index, 1)) {
            $secondSwapIndex = JR.i32($lastMinusOneIndex - $index);
            $temp = $list.removeAt_1($index);
            $list.addAt_2($index, $list.removeAt_1($secondSwapIndex));
            $list.addAt_2(JR.i32($secondSwapIndex + 1), $temp);
        }
        }
    }
    method log_1($list is copy) {
        my $S_LABEL = ' s: ';
        my $size = $list.size_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_TOTAL_LABEL);
        $stringBuffer.appendint_1($size);
        {
            my $index = JR.i32($size - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            my $usedList = $list.jf_objectArray[$index];
            $stringBuffer.append_1($S_LABEL);
            $stringBuffer.appendint_1($usedList.size_0());
        }
        }
        return $stringBuffer.toString_0();
    }
    method getImmutableInstance_0() {
        return $!jf_immutableInstance;
    }
    method main_1($args is copy) {
        $jci_BasicArrayListUtil or org::allbinary::util::BasicArrayListUtil.jclinit;
        my $commonPhoneStrings = JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0();
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $list.add_1($commonPhoneStrings.jf_ONE);
        $list.add_1($commonPhoneStrings.jf_TWO);
        $list.add_1($commonPhoneStrings.jf_THREE);
        $list.add_1($commonPhoneStrings.jf_FOUR);
        $list.add_1($commonPhoneStrings.jf_FIVE);
        $list.add_1($commonPhoneStrings.jf_SIX);
        $list.add_1($commonPhoneStrings.jf_SEVEN);
        $list.add_1($commonPhoneStrings.jf_EIGHT);
        $list.add_1($commonPhoneStrings.jf_NINE);
        JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0().reverse_1($list);
        JR.c('java::lang::System').jsget_out.println_1($list.toString_0());
    }
}


JR.register('org::allbinary::util::BasicArrayListUtil', org::allbinary::util::BasicArrayListUtil);

