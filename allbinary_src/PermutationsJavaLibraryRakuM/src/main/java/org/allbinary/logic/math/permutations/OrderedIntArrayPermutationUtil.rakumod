# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderedIntArrayPermutationUtil;
my $jsf_OrderedIntArrayPermutationUtil__instance = Any;

class org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil is java::lang::Object {
    has $.jf_TOTAL_ITERATIONS_TABLE is rw = Any;
    has $.jf_FINISHED is rw = Any;

    submethod TWEAK() { $jci_OrderedIntArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil.jclinit; }

    method jclinit() {
        return if $jci_OrderedIntArrayPermutationUtil;
        $jci_OrderedIntArrayPermutationUtil = True;
        $jsf_OrderedIntArrayPermutationUtil__instance = JR.c('org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil').new.jinit_OrderedIntArrayPermutationUtil_0();
    }
    method jsget_instance() is rw { $jci_OrderedIntArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil.jclinit; $jsf_OrderedIntArrayPermutationUtil__instance }

    method initFields_OrderedIntArrayPermutationUtil() {
        $!jf_TOTAL_ITERATIONS_TABLE = 'Total Iterations: ';
        $!jf_FINISHED = "\nFINISHED";
        self;
    }
    method getInstance_0() {
        $jci_OrderedIntArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil.jclinit;
        return $jsf_OrderedIntArrayPermutationUtil__instance;
    }
    method jinit_OrderedIntArrayPermutationUtil_0() {
        self.jinit_Object_0();
        self.initFields_OrderedIntArrayPermutationUtil();
        self;
    }
    method getNext_1($data is copy) {
        my $length = $data.elems;
        my $i = JR.i32($length - 1);
        while (($data[JR.i32($i - 1)] >= $data[$i])) {
            $i = JR.i32($i - 1);
        }
        my $j = $length;
        while (($data[JR.i32($j - 1)] <= $data[JR.i32($i - 1)])) {
            $j = JR.i32($j - 1);
        }
        self.swap_3($data, JR.i32($i - 1), JR.i32($j - 1));
        JR.inc('INT', $i, 1);
        $j = $length;
        while (($i < $j)) {
            self.swap_3($data, JR.i32($i - 1), JR.i32($j - 1));
            JR.inc('INT', $i, 1);
            JR.inc('INT', $j, -1);
        }
    }
    method swap_3($data is copy, $a is copy, $b is copy) {
        my $temp = $data[$a];
        $data[$a] = $data[$b];
        $data[$b] = $temp;
    }
    method factorial_1($dataLength is copy) {
        my $temp = 1;
        if (($dataLength > 1)) {
            {
                my $i = 1;
                loop (; ($i <= $dataLength); JR.inc('INT', $i, 1)) {
                $temp = JR.i64($temp * $i);
            }
            }
        }
        return $temp;
    }
    method generate_2($data is copy, $visitor is copy) {
        my $iterations = self.factorial_1($data.elems);
        JR.c('java::lang::System').jsget_out.print_1($!jf_TOTAL_ITERATIONS_TABLE);
        JR.c('java::lang::System').jsget_out.println_1($iterations);
        {
            my $count = 0;
            loop (; ($count < JR.i64($iterations - 1)); JR.inc('LONG', $count, 1)) {
            self.getNext_1($data);
            $visitor.visit_1(self);
        }
        }
        JR.c('java::lang::System').jsget_out.println_1($!jf_FINISHED);
    }
    method main_1($args is copy) {
        $jci_OrderedIntArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil.jclinit;
        my $TOTAL = 3;
        my $data = JR.newArray($TOTAL, 0);
        {
            my $i = 0;
            loop (; ($i < $TOTAL); JR.inc('INT', $i, 1)) {
            $data[$i] = $i;
        }
        }
        my $permutationVisitor = JR.c('org::allbinary::logic::math::permutations::IntPermutationVisitor').new.jinit_IntPermutationVisitor_1($data);
        my $ORIGINAL_DATA_LABEL = 'Original Data: ';
        JR.c('java::lang::System').jsget_out.print_1($ORIGINAL_DATA_LABEL);
        $permutationVisitor.print_2($data, JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0());
        JR.c('org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil').getInstance_0().generate_2($data, $permutationVisitor);
    }
}


JR.register('org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil', org::allbinary::logic::math::permutations::OrderedIntArrayPermutationUtil);

