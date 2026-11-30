# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_TouchButton;

class org::allbinary::input::motion::button::TouchButton is org::allbinary::graphics::paint::Paintable {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_touchButtonInput is rw = Any;
    has $.jf_animationInterface is rw = Any;
    has $.jf_hintAnimationInterface is rw = Any;
    has $.jf_rawRectangle is rw = Any;
    has $.jf_xBorder is rw = 0;
    has $.jf_yBorder is rw = 0;
    has $.jf_rectangleP is rw = Any;
    has $.jf_cellPositionP is rw = Any;
    has $.jf_animationX is rw = 0;
    has $.jf_animationY is rw = 0;
    has $.jf_hintAnimationY is rw = 0;

    submethod TWEAK() { $jci_TouchButton or org::allbinary::input::motion::button::TouchButton.jclinit; }

    method jclinit() {
        return if $jci_TouchButton;
        $jci_TouchButton = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_TouchButton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_rectangleP = JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON;
        self;
    }
    method createButton_6($touchButtonInput is copy, $touchButtonResource is copy, $rawRectangle is copy, $cellPosition is copy, $xBorder is copy, $yBorder is copy) {
        $jci_TouchButton or org::allbinary::input::motion::button::TouchButton.jclinit;
        return JR.c('org::allbinary::input::motion::button::TouchButton').new.jinit_TouchButton_7($touchButtonInput, JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1($touchButtonResource.jf_RESOURCE).getInstance_1(0), JR.c('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory').getInstance_0().get_1($touchButtonResource.jf_HINT).getInstance_1(0), $rawRectangle, $cellPosition, $xBorder, $yBorder);
    }
    method jinit_TouchButton_7($touchButtonInput is copy, $animationInterface is copy, $hintAnimationInterface is copy, $rawRectangle is copy, $cellPosition is copy, $xBorder is copy, $yBorder is copy) {
        self.jinit_Paintable_0();
        self.initFields_TouchButton();
        $!jf_touchButtonInput = $touchButtonInput;
        $!jf_animationInterface = $animationInterface;
        $!jf_hintAnimationInterface = $hintAnimationInterface;
        $!jf_rawRectangle = $rawRectangle;
        $!jf_cellPositionP = $cellPosition;
        $!jf_xBorder = $xBorder;
        $!jf_yBorder = $yBorder;
        self.updateRectangle_0();
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Created: ').append_1(self.toString_0()).toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method paintHint_1($graphics is copy) {
        $!jf_hintAnimationInterface.paintXY_3($graphics, $!jf_animationX, $!jf_hintAnimationY);
    }
    method paint_1($graphics is copy) {
        $!jf_animationInterface.paintXY_3($graphics, $!jf_animationX, $!jf_animationY);
    }
    method updateRectangle_0() {
        {
            my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
            my $x = JR.i32($!jf_rawRectangle.getWidth_0() * $!jf_cellPositionP.getColumn_0());
            my $y = JR.i32($!jf_rawRectangle.getHeight_0() * $!jf_cellPositionP.getRow_0());
            $!jf_rectangleP = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2(JR.i32($x + $!jf_xBorder), JR.i32($y + $!jf_yBorder)), $!jf_rawRectangle.getWidth_0(), $!jf_rawRectangle.getHeight_0());
            my $point = $!jf_rectangleP.getPoint_0();
            $!jf_animationX = $point.getX_0();
            $!jf_animationY = $point.getY_0();
            $!jf_hintAnimationY = JR.i32($!jf_animationY - 32);
            CATCH { default {
                my $jcaughtN71517 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71517, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71517;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'updateRectangle', $e);
                } else {
                    JR.throw($jcaughtN71517);
                }
            } }
        }
    }
    method getCellPosition_0() {
        return $!jf_cellPositionP;
    }
    method getRectangle_0() {
        return $!jf_rectangleP;
    }
    method getTouchButtonInput_0() {
        return $!jf_touchButtonInput;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $stringBuffer.append_1('TouchButton: ');
        $stringBuffer.append_1($stringUtil.toString_1(self.getRectangle_0()));
        $stringBuffer.append_1(' CellPosition: ');
        $stringBuffer.append_1($stringUtil.toString_1($!jf_cellPositionP));
        $stringBuffer.append_1(' xBorder: ');
        $stringBuffer.appendint_1($!jf_xBorder);
        $stringBuffer.append_1(' yBorder: ');
        $stringBuffer.appendint_1($!jf_yBorder);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::motion::button::TouchButton', org::allbinary::input::motion::button::TouchButton);

