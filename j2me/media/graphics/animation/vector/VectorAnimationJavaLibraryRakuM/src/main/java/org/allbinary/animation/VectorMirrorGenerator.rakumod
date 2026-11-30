# Generated Code Do Not Modify
# package org.allbinary.animation
use v6.d;
need JR;
need java::lang::Object;
my $jci_VectorMirrorGenerator;
my $jsf_VectorMirrorGenerator__instance = Any;

class org::allbinary::animation::VectorMirrorGenerator is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_vectorAnimationUtil is rw = Any;

    submethod TWEAK() { $jci_VectorMirrorGenerator or org::allbinary::animation::VectorMirrorGenerator.jclinit; }

    method jclinit() {
        return if $jci_VectorMirrorGenerator;
        $jci_VectorMirrorGenerator = True;
        $jsf_VectorMirrorGenerator__instance = JR.c('org::allbinary::animation::VectorMirrorGenerator').new.jinit_VectorMirrorGenerator_0();
    }
    method jsget_instance() is rw { $jci_VectorMirrorGenerator or org::allbinary::animation::VectorMirrorGenerator.jclinit; $jsf_VectorMirrorGenerator__instance }

    method initFields_VectorMirrorGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_vectorAnimationUtil = JR.c('org::allbinary::animation::VectorAnimationUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_VectorMirrorGenerator or org::allbinary::animation::VectorMirrorGenerator.jclinit;
        return $jsf_VectorMirrorGenerator__instance;
    }
    method jinit_VectorMirrorGenerator_0() {
        self.jinit_Object_0();
        self.initFields_VectorMirrorGenerator();
        self;
    }
    multi method getInstance_2($points is copy where { !.defined || $_ ~~ Positional }, Int $width is copy) {
        {
            my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
            my $pointBasicArrayList = Any;
            my $nextPoints = Any;
            my $size2 = 0;
            my $size = $points.elems;
            my $pointsBasicArrayList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($size);
            {
                my $frame = 0;
                loop (; ($frame < $size); JR.inc('INT', $frame, 1)) {
                $nextPoints = $points[$frame];
                $size2 = $nextPoints.elems;
                $pointBasicArrayList = JR.c('org::allbinary::util::BasicArrayListS').new.jinit_BasicArrayListS_1($size2);
                {
                    my $index = 0;
                    loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
                    $pointBasicArrayList.add_1($pointFactory.createXY_2($nextPoints[$index][0], $nextPoints[$index][1]));
                }
                }
                $pointsBasicArrayList.add_1($pointBasicArrayList);
            }
            }
            {
                my $index = 0;
                loop (; ($index < $points.elems); JR.inc('INT', $index, 1)) {
                $pointsBasicArrayList.add_1(self.getInstance_2($pointsBasicArrayList.jf_objectArray[$index], $width));
            }
            }
            my $newPoints = $!jf_vectorAnimationUtil.toAnimationArrayFromListOfPointList_1($pointsBasicArrayList);
            return $newPoints;
            CATCH { default {
                my $jcaughtN68466 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68466, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68466;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_INT_ARRAY_ARRAY_ARRAY;
                } else {
                    JR.throw($jcaughtN68466);
                }
            } }
        }
    }
    multi method getInstance_2($pointBasicArrayList is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::util::BasicArrayList')) }, Int $width is copy) {
        my $graphicsPipe = JR.c('org::allbinary::graphics::pipeline::BasicGraphicsPipeline').new.jinit_BasicGraphicsPipeline_1($pointBasicArrayList);
        $graphicsPipe.createMatrix_0();
        $graphicsPipe.mirror_1($width);
        return $graphicsPipe.getMatrix_0();
    }
}


JR.register('org::allbinary::animation::VectorMirrorGenerator', org::allbinary::animation::VectorMirrorGenerator);

