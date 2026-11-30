# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::game::combat::damage::DamageFloaters;
my $jci_AnimationDamageFloaters;

class org::allbinary::game::combat::damage::AnimationDamageFloaters is org::allbinary::game::combat::damage::DamageFloaters {
    has $.jf_logUtil is rw = Any;
    has $.jf_layerInterface is rw = Any;
    has $.jf_animationInterfaceArray is rw = Any;
    has $.jf_circularIndexUtil is rw = Any;
    has $.jf_dx is rw = 0;
    has $.jf_dy is rw = 0;

    submethod TWEAK() { $jci_AnimationDamageFloaters or org::allbinary::game::combat::damage::AnimationDamageFloaters.jclinit; }

    method jclinit() {
        return if $jci_AnimationDamageFloaters;
        $jci_AnimationDamageFloaters = True;
        org::allbinary::game::combat::damage::DamageFloaters.jclinit;
    }

    method initFields_AnimationDamageFloaters() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AnimationDamageFloaters_4($layerInterface is copy, $animationInterfaceArray is copy, $dx is copy, $dy is copy) {
        self.jinit_DamageFloaters_0();
        self.initFields_AnimationDamageFloaters();
        $!jf_animationInterfaceArray = $animationInterfaceArray;
        {
            my $index = JR.i32($!jf_animationInterfaceArray.elems - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            $!jf_animationInterfaceArray[$index].setFrame_1(JR.i32($!jf_animationInterfaceArray[$index].getSize_0() - 1));
        }
        }
        $!jf_layerInterface = $layerInterface;
        $!jf_circularIndexUtil = JR.c('org::allbinary::util::CircularIndexUtil').createInstance_1($!jf_animationInterfaceArray.elems);
        $!jf_dx = $dx;
        $!jf_dy = $dy;
        self;
    }
    method add_1($damage is copy) {
        my $i = $!jf_circularIndexUtil.getIndex_0();
        $!jf_animationInterfaceArray[$i].setFrame_1(0);
        $!jf_circularIndexUtil.next_0();
    }
    method paint_1($graphics is copy) {
        {
            my $viewPosition = $!jf_layerInterface.getViewPosition_0();
            my $x = $viewPosition.getX_0();
            my $y = $viewPosition.getY_0();
            {
                my $index = 0;
                loop (; ($index < $!jf_animationInterfaceArray.elems); JR.inc('INT', $index, 1)) {
                my $animationInterface = $!jf_animationInterfaceArray[$index];
                if (($animationInterface.getFrame_0() < JR.i32($animationInterface.getAnimationSize_0() - 1))) {
                    my $delta = JR.i32($animationInterface.getFrame_0() * 20);
                    $animationInterface.paintXY_3($graphics, JR.i32($x + $!jf_dx), JR.i32(JR.i32($y - $delta) + $!jf_dy));
                    $animationInterface.nextFrame_0();
                }
            }
            }
            CATCH { default {
                my $jcaughtN71995 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71995, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71995;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            my $canvasStrings = JR.c('org::allbinary::graphics::displayable::CanvasStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $canvasStrings.jf_PAINT, $e);
                } else {
                    JR.throw($jcaughtN71995);
                }
            } }
        }
    }
}


JR.register('org::allbinary::game::combat::damage::AnimationDamageFloaters', org::allbinary::game::combat::damage::AnimationDamageFloaters);

