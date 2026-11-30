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
    has $.jf_rawRectangle is rw = Any;
    has $.jf_xBorder is rw = 0;
    has $.jf_yBorder is rw = 0;
    has $.jf_rectangle is rw = Any;
    has $.jf_cellPosition is rw = Any;
    has $.jf_animationX is rw = 0;
    has $.jf_animationY is rw = 0;

    submethod TWEAK() { $jci_TouchButton or org::allbinary::input::motion::button::TouchButton.jclinit; }

    method jclinit() {
        return if $jci_TouchButton;
        $jci_TouchButton = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_TouchButton() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_rectangle = JR.c('org::allbinary::graphics::RectangleFactory').jsget_SINGLETON;
        self;
    }
    method jinit_TouchButton_6($touchButtonInput is copy, $animationInterface is copy, $rawRectangle is copy, $cellPosition is copy, $xBorder is copy, $yBorder is copy) {
        self.jinit_Paintable_0();
        self.initFields_TouchButton();
        $!jf_touchButtonInput = $touchButtonInput;
        $!jf_animationInterface = $animationInterface;
        $!jf_rawRectangle = $rawRectangle;
        $!jf_cellPosition = $cellPosition;
        $!jf_xBorder = $xBorder;
        $!jf_yBorder = $yBorder;
        self.updateRectangle_0();
        $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Created: ').append_1(self.toString_0()).toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method paint_1($graphics is copy) {
        $!jf_animationInterface.paintXY_3($graphics, $!jf_animationX, $!jf_animationY);
    }
    method updateRectangle_0() {
        {
            my $x = JR.i32($!jf_rawRectangle.getWidth_0() * $!jf_cellPosition.getColumn_0());
            my $y = JR.i32($!jf_rawRectangle.getHeight_0() * $!jf_cellPosition.getRow_0());
            my $pointFactory = JR.c('org::allbinary::graphics::PointFactory').getInstance_0();
            $!jf_rectangle = JR.c('org::allbinary::graphics::Rectangle').new.jinit_Rectangle_3($pointFactory.createXY_2(JR.i32($x + $!jf_xBorder), JR.i32($y + $!jf_yBorder)), $!jf_rawRectangle.getWidth_0(), $!jf_rawRectangle.getHeight_0());
            my $point = $!jf_rectangle.getPoint_0();
            $!jf_animationX = $point.getX_0();
            $!jf_animationY = $point.getY_0();
            CATCH { default {
                my $jcaughtN70691 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70691, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70691;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'updateRectangle', $e);
                } else {
                    JR.throw($jcaughtN70691);
                }
            } }
        }
    }
    method getCellPositionP_0() {
        return $!jf_cellPosition;
    }
    method getRectangleP_0() {
        return $!jf_rectangle;
    }
    method getTouchButtonInput_0() {
        return $!jf_touchButtonInput;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $stringBuffer.append_1('TouchButton: ');
        $stringBuffer.append_1($stringUtil.toString_1($!jf_rectangle));
        $stringBuffer.append_1(' CellPosition: ');
        $stringBuffer.append_1($stringUtil.toString_1($!jf_cellPosition));
        $stringBuffer.append_1(' xBorder: ');
        $stringBuffer.appendint_1($!jf_xBorder);
        $stringBuffer.append_1(' yBorder: ');
        $stringBuffer.appendint_1($!jf_yBorder);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::motion::button::TouchButton', org::allbinary::input::motion::button::TouchButton);

