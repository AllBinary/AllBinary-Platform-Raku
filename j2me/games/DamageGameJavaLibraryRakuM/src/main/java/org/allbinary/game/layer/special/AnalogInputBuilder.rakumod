# Generated Code Do Not Modify
# package org.allbinary.game.layer.special
use v6.d;
need JR;
need java::lang::Object;
my $jci_AnalogInputBuilder;
my $jsf_AnalogInputBuilder__instance = Any;

class org::allbinary::game::layer::special::AnalogInputBuilder is java::lang::Object {

    submethod TWEAK() { $jci_AnalogInputBuilder or org::allbinary::game::layer::special::AnalogInputBuilder.jclinit; }

    method jclinit() {
        return if $jci_AnalogInputBuilder;
        $jci_AnalogInputBuilder = True;
        $jsf_AnalogInputBuilder__instance = JR.c('org::allbinary::game::layer::special::AnalogInputBuilder').new.jinit_AnalogInputBuilder_0();
    }
    method jsget_instance() is rw { $jci_AnalogInputBuilder or org::allbinary::game::layer::special::AnalogInputBuilder.jclinit; $jsf_AnalogInputBuilder__instance }

    method initFields_AnalogInputBuilder() {
        self;
    }

    method jinit_AnalogInputBuilder_0() {
        self.jinit_Object_0();
        self.initFields_AnalogInputBuilder();
        self;
    }
    method getInstance_0() {
        $jci_AnalogInputBuilder or org::allbinary::game::layer::special::AnalogInputBuilder.jclinit;
        return $jsf_AnalogInputBuilder__instance;
    }
    method disable_2($inputProcessorArray is copy, $collidableDestroyableDamageableLayer is copy) {
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP] = JR.c('org::allbinary::game::layer::special::SpecialUpGameInputProcessor').new.jinit_SpecialUpGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN] = JR.c('org::allbinary::game::layer::special::SpecialDownGameInputProcessor').new.jinit_SpecialDownGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT] = JR.c('org::allbinary::game::layer::special::SpecialRightGameInputProcessor').new.jinit_SpecialRightGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT] = JR.c('org::allbinary::game::layer::special::SpecialLeftGameInputProcessor').new.jinit_SpecialLeftGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0] = JR.c('org::allbinary::game::layer::special::Special1GameInputProcessor').new.jinit_Special1GameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM5] = JR.c('org::allbinary::game::layer::special::Special3GameInputProcessor').new.jinit_Special3GameInputProcessor_1($collidableDestroyableDamageableLayer);
    }
    method enable_2($inputProcessorArray is copy, $collidableDestroyableDamageableLayer is copy) {
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_UP] = JR.c('org::allbinary::game::layer::special::SpecialAnalogUpGameInputProcessor').new.jinit_SpecialAnalogUpGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_DOWN] = JR.c('org::allbinary::game::layer::special::SpecialAnalogDownGameInputProcessor').new.jinit_SpecialAnalogDownGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_RIGHT] = JR.c('org::allbinary::game::layer::special::SpecialAnalogRightGameInputProcessor').new.jinit_SpecialAnalogRightGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_LEFT] = JR.c('org::allbinary::game::layer::special::SpecialAnalogLeftGameInputProcessor').new.jinit_SpecialAnalogLeftGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM0] = JR.c('org::allbinary::game::layer::special::SpecialAnalogLeftTriggerGameInputProcessor').new.jinit_SpecialAnalogLeftTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer);
        $inputProcessorArray[JR.c('javax::microedition::lcdui::Canvas').jsget_KEY_NUM5] = JR.c('org::allbinary::game::layer::special::SpecialAnalogRightTriggerGameInputProcessor').new.jinit_SpecialAnalogRightTriggerGameInputProcessor_1($collidableDestroyableDamageableLayer);
    }
}


JR.register('org::allbinary::game::layer::special::AnalogInputBuilder', org::allbinary::game::layer::special::AnalogInputBuilder);

