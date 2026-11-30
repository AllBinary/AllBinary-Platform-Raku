# Generated Code Do Not Modify
# package org.allbinary.game.rand
use v6.d;
need JR;
need java::lang::Object;
my $jci_MyRandomFactory;
my $jsf_MyRandomFactory__instance = Any;

class org::allbinary::game::rand::MyRandomFactory is java::lang::Object {
    has $.jf_mathUtil is rw = Any;
    has $.jf_rand is rw = Any;

    submethod TWEAK() { $jci_MyRandomFactory or org::allbinary::game::rand::MyRandomFactory.jclinit; }

    method jclinit() {
        return if $jci_MyRandomFactory;
        $jci_MyRandomFactory = True;
        $jsf_MyRandomFactory__instance = JR.c('org::allbinary::game::rand::MyRandomFactory').new.jinit_MyRandomFactory_0();
    }
    method jsget_instance() is rw { $jci_MyRandomFactory or org::allbinary::game::rand::MyRandomFactory.jclinit; $jsf_MyRandomFactory__instance }

    method initFields_MyRandomFactory() {
        $!jf_mathUtil = JR.c('org::allbinary::logic::math::MathUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_MyRandomFactory or org::allbinary::game::rand::MyRandomFactory.jclinit;
        return $jsf_MyRandomFactory__instance;
    }
    method jinit_MyRandomFactory_0() {
        self.jinit_Object_0();
        self.initFields_MyRandomFactory();
        $!jf_rand = JR.c('java::util::Random').new.jinit_Random_1(JR.c('java::lang::System').currentTimeMillis_0());
        self;
    }
    method setSeed_1($seed is copy) {
        $!jf_rand = JR.c('java::util::Random').new.jinit_Random_1($seed);
    }
    method getNextInt_1($range is copy) {
        my $div = JR.i32((JR.idiv(JR.c('java::lang::Integer').jsget_MAX_VALUE, $range)) + 1);
        return (JR.idiv($!jf_rand.nextInt_0(), $div));
    }
    method getAbsoluteNextInt_1($range is copy) {
        return $!jf_mathUtil.abs_1(self.getNextInt_1($range));
    }
    method getAbsoluteNextIntAllowZero_1($range is copy) {
        if (($range == 0)) {
            return 0;
        } else {
            return $!jf_mathUtil.abs_1(self.getNextInt_1($range));
        }
    }
    method shuffle_1($intArray is copy) {
        self.shuffleTotal_2($intArray, JR.i32($intArray.elems * 7));
    }
    method shuffleTotal_2($intArray is copy, $shuffleTotal is copy) {
        my $size = $intArray.elems;
        my $randomIndex = 0;
        my $randomIndex2 = 0;
        my $value = 0;
        {
            my $index = 0;
            loop (; ($index < $shuffleTotal); JR.inc('INT', $index, 1)) {
            $randomIndex = self.getAbsoluteNextIntAllowZero_1($size);
            $randomIndex2 = self.getAbsoluteNextIntAllowZero_1($size);
            $value = $intArray[$randomIndex];
            $intArray[$randomIndex] = $intArray[$randomIndex2];
            $intArray[$randomIndex2] = $value;
        }
        }
    }
    method shuffle2_2($intArray is copy, $intArray2 is copy) {
        self.shuffle2Total_3($intArray, $intArray2, JR.i32($intArray.elems * 7));
    }
    method shuffle2Total_3($intArray is copy, $intArray2 is copy, $shuffleTotal is copy) {
        my $size = $intArray.elems;
        my $randomIndex = 0;
        my $randomIndex2 = 0;
        my $value = 0;
        my $value2 = 0;
        {
            my $index = 0;
            loop (; ($index < $shuffleTotal); JR.inc('INT', $index, 1)) {
            $randomIndex = self.getAbsoluteNextIntAllowZero_1($size);
            $randomIndex2 = self.getAbsoluteNextIntAllowZero_1($size);
            $value = $intArray[$randomIndex];
            $value2 = $intArray2[$randomIndex];
            $intArray[$randomIndex] = $intArray[$randomIndex2];
            $intArray[$randomIndex2] = $value;
            $intArray2[$randomIndex] = $intArray2[$randomIndex2];
            $intArray2[$randomIndex2] = $value2;
        }
        }
    }
    method main_1($args is copy) {
        $jci_MyRandomFactory or org::allbinary::game::rand::MyRandomFactory.jclinit;
        my $randomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        my $stringBuilder = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        my $size2 = 100;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            $stringBuilder.appendint_1($randomFactory.getAbsoluteNextInt_1(3)).append_1($commonSeps.jf_COMMA);
        }
        }
        JR.c('java::lang::System').jsget_out.println_1($stringBuilder.toString_0());
        $stringBuilder.delete_2(0, $stringBuilder.length_0());
        my $intArray = JR.newArray(52, 0);
        my $intArray2 = JR.newArray(52, 0);
        my $size = $intArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $intArray[$index] = $index;
            $intArray2[$index] = $index;
        }
        }
        $randomFactory.shuffle2_2($intArray, $intArray2);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $stringBuilder.appendint_1($intArray[$index]).append_1($commonSeps.jf_COMMA);
        }
        }
        JR.c('java::lang::System').jsget_out.println_1($stringBuilder.toString_0());
        $stringBuilder.delete_2(0, $stringBuilder.length_0());
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $stringBuilder.appendint_1($intArray2[$index]).append_1($commonSeps.jf_COMMA);
        }
        }
        JR.c('java::lang::System').jsget_out.println_1($stringBuilder.toString_0());
        my $found = False;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $found = False;
            {
                my $index2 = 0;
                loop (; ($index2 < $size); JR.inc('INT', $index2, 1)) {
                if (($intArray[$index2] == $index)) {
                    $found = True;
                }
            }
            }
            if ((!$found)) {
                JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
            }
        }
        }
    }
}


JR.register('org::allbinary::game::rand::MyRandomFactory', org::allbinary::game::rand::MyRandomFactory);

