# Generated Code Do Not Modify
# package org.allbinary.image
use v6.d;
need JR;
need java::lang::Object;
my $jci_IndexedAnimationToImageArrayUtil;

class org::allbinary::image::IndexedAnimationToImageArrayUtil is java::lang::Object {

    submethod TWEAK() { $jci_IndexedAnimationToImageArrayUtil or org::allbinary::image::IndexedAnimationToImageArrayUtil.jclinit; }

    method jclinit() {
        return if $jci_IndexedAnimationToImageArrayUtil;
        $jci_IndexedAnimationToImageArrayUtil = True;
    }

    method initFields_IndexedAnimationToImageArrayUtil() {
        self;
    }

    method jinit_IndexedAnimationToImageArrayUtil_0() {
        self.jinit_Object_0();
        self.initFields_IndexedAnimationToImageArrayUtil();
        self;
    }
    method getInstance_3($width is copy, $height is copy, $sequentialAnimationInterface is copy) {
        $jci_IndexedAnimationToImageArrayUtil or org::allbinary::image::IndexedAnimationToImageArrayUtil.jclinit;
        my $size = $sequentialAnimationInterface.getAnimationSize_0();
        my $imageArray = JR.newArray($size, Any);
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $sequentialAnimationInterface.setFrame_1($index);
            $imageArray[$index] = JR.c('org::allbinary::image::AnimationFrameToImageUtil').getInstance_0().getInstanceWH_3($width, $height, $sequentialAnimationInterface);
        }
        }
        return $imageArray;
    }
}


JR.register('org::allbinary::image::IndexedAnimationToImageArrayUtil', org::allbinary::image::IndexedAnimationToImageArrayUtil);

