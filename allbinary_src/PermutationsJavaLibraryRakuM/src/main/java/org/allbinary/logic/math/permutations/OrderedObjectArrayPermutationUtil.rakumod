# Generated Code Do Not Modify
# package org.allbinary.logic.math.permutations
use v6.d;
need JR;
need java::lang::Object;
my $jci_OrderedObjectArrayPermutationUtil;
my $jsf_OrderedObjectArrayPermutationUtil__instance = Any;

class org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil is java::lang::Object {
    has $.jf_TOTAL_ITERATIONS_TABLE is rw = Any;
    has $.jf_FINISHED is rw = Any;

    submethod TWEAK() { $jci_OrderedObjectArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil.jclinit; }

    method jclinit() {
        return if $jci_OrderedObjectArrayPermutationUtil;
        $jci_OrderedObjectArrayPermutationUtil = True;
        $jsf_OrderedObjectArrayPermutationUtil__instance = JR.c('org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil').new.jinit_OrderedObjectArrayPermutationUtil_0();
    }
    method jsget_instance() is rw { $jci_OrderedObjectArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil.jclinit; $jsf_OrderedObjectArrayPermutationUtil__instance }

    method initFields_OrderedObjectArrayPermutationUtil() {
        $!jf_TOTAL_ITERATIONS_TABLE = 'Total Iterations: ';
        $!jf_FINISHED = "\nFINISHED";
        self;
    }
    method getInstance_0() {
        $jci_OrderedObjectArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil.jclinit;
        return $jsf_OrderedObjectArrayPermutationUtil__instance;
    }
    method jinit_OrderedObjectArrayPermutationUtil_0() {
        self.jinit_Object_0();
        self.initFields_OrderedObjectArrayPermutationUtil();
        self;
    }
    method getNext_1($data is copy) {
        my $length = $data.elems;
        my $i = JR.i32($length - 1);
        my $tsUtil = JR.c('org::allbinary::TsUtil').getInstance_0();
        while (($tsUtil.hashCode_1($data[JR.i32($i - 1)]) >= $tsUtil.hashCode_1($data[$i]))) {
            $i = JR.i32($i - 1);
        }
        my $j = $length;
        while (($tsUtil.hashCode_1($data[JR.i32($j - 1)]) <= $tsUtil.hashCode_1($data[JR.i32($i - 1)]))) {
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
        $jci_OrderedObjectArrayPermutationUtil or org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil.jclinit;
        my $TOTAL = 7;
        my $data = JR.newArray($TOTAL, Any);
        {
            my $i = 0;
            loop (; ($i < $TOTAL); JR.inc('INT', $i, 1)) {
            $data[$i] = JR.c('org::allbinary::logic::math::permutations::ComparableObject').new.jinit_ComparableObject_0();
        }
        }
        JR.c('java::util::Arrays').sort_1($data);
        my $permutationVisitor = JR.c('org::allbinary::logic::math::permutations::ObjectPermutationVisitor').new.jinit_ObjectPermutationVisitor_1($data);
        my $ORIGINAL_DATA_LABEL = 'Original Data: ';
        JR.c('java::lang::System').jsget_out.print_1($ORIGINAL_DATA_LABEL);
        $permutationVisitor.visit_1($data);
        JR.c('org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil').getInstance_0().generate_2($data, $permutationVisitor);
    }
}


JR.register('org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil', org::allbinary::logic::math::permutations::OrderedObjectArrayPermutationUtil);

