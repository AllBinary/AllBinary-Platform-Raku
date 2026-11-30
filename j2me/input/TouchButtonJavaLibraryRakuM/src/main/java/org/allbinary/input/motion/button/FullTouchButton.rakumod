# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::input::motion::button::TouchButton;
my $jci_FullTouchButton;

class org::allbinary::input::motion::button::FullTouchButton is org::allbinary::input::motion::button::TouchButton {

    submethod TWEAK() { $jci_FullTouchButton or org::allbinary::input::motion::button::FullTouchButton.jclinit; }

    method jclinit() {
        return if $jci_FullTouchButton;
        $jci_FullTouchButton = True;
        org::allbinary::input::motion::button::TouchButton.jclinit;
    }

    method initFields_FullTouchButton() {
        self;
    }
    method createButton_6($touchButtonInput is copy, $touchButtonResource is copy, $rawRectangle is copy, $cellPosition is copy, $xBorder is copy, $yBorder is copy) {
        $jci_FullTouchButton or org::allbinary::input::motion::button::FullTouchButton.jclinit;
        return JR.c('org::allbinary::input::motion::button::FullTouchButton').new.jinit_FullTouchButton_7($touchButtonInput, JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1($touchButtonResource.jf_RESOURCE).getInstance_1(0), JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1($touchButtonResource.jf_HINT).getInstance_1(0), $rawRectangle, $cellPosition, $xBorder, $yBorder);
    }
    method jinit_FullTouchButton_7($touchButtonInput is copy, $animationInterface is copy, $hintAnimationInterface is copy, $rawRectangle is copy, $cellPosition is copy, $xBorder is copy, $yBorder is copy) {
        self.jinit_TouchButton_7($touchButtonInput, $animationInterface, $hintAnimationInterface, $rawRectangle, $cellPosition, $xBorder, $yBorder);
        self.initFields_FullTouchButton();
        self;
    }
    method updateRectangle_0() {
        {
            my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
            my $x = JR.i32(self.jf_rawRectangle.getWidth_0() * self.jf_cellPositionP.getColumn_0());
            my $y = JR.i32(self.jf_rawRectangle.getHeight_0() * self.jf_cellPositionP.getRow_0());
            self.jf_rectangleP = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2($x, $y), JR.arith('PLUS', self.jf_rawRectangle.getWidth_0(), (JR.arith('MULTIPLY', 2, self.jf_xBorder))), JR.arith('PLUS', self.jf_rawRectangle.getHeight_0(), (JR.arith('MULTIPLY', 2, self.jf_yBorder))));
            my $point = self.jf_rectangleP.getPoint_0();
            self.jf_animationX = JR.arith('PLUS', $point.getX_0(), self.jf_xBorder);
            self.jf_animationY = JR.arith('PLUS', $point.getY_0(), self.jf_yBorder);
            self.jf_hintAnimationY = JR.shr(JR.arith('MINUS', self.jf_animationY, self.jf_rectangleP.getHeight_0()), 1);
            CATCH { default {
                my $jcaughtN68780 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68780, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68780;
            self.jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'updateRectangle', $e);
                } else {
                    JR.throw($jcaughtN68780);
                }
            } }
        }
    }
}


JR.register('org::allbinary::input::motion::button::FullTouchButton', org::allbinary::input::motion::button::FullTouchButton);

