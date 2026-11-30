# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
use v6.d;
need JR;
need java::lang::Object;
my $jci_CommandTextItemArrayFactory;

class org::allbinary::graphics::form::item::CommandTextItemArrayFactory is java::lang::Object {
    has $.jf_list is rw = Any;
    has $.jf_visitorInterface is rw = Any;

    submethod TWEAK() { $jci_CommandTextItemArrayFactory or org::allbinary::graphics::form::item::CommandTextItemArrayFactory.jclinit; }

    method jclinit() {
        return if $jci_CommandTextItemArrayFactory;
        $jci_CommandTextItemArrayFactory = True;
    }

    method initFields_CommandTextItemArrayFactory() {
        $!jf_list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_CommandTextItemArrayFactory_1($visitorInterface is copy) {
        self.jinit_Object_0();
        self.initFields_CommandTextItemArrayFactory();
        $!jf_visitorInterface = $visitorInterface;
        self;
    }
    method getInstance_3($vector is copy, $backgroundBasicColor is copy, $foregroundBasicColor is copy) {
        my $vectorUtil = JR.c('org::allbinary::logic::VectorUtil').getInstance_0();
        my $size = $vectorUtil.getSize_1($vector);
        $!jf_list.clear_0();
        my $textItem = Any;
        my $priorityLimit = 7;
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        my $isLargeEnoughDisplayForBigMenu = ((($displayInfo.isPortrait_0() && ($displayInfo.getLastHeight_0() >= JR.c('org::allbinary::graphics::form::ScreenInfo').getInstance_0().jf_MEDIUM_WIDTH))) || (((!$displayInfo.isPortrait_0()) && ($displayInfo.getLastWidth_0() >= JR.c('org::allbinary::graphics::form::ScreenInfo').getInstance_0().jf_MEDIUM_WIDTH))));
        if (((!$isLargeEnoughDisplayForBigMenu) && ($size > 3))) {
            $priorityLimit = 3;
        }
        my $command = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $command = $vectorUtil.elementAt_2($vector, $index);
            if (($command.getPriority_0() < $priorityLimit)) {
                my $aBoolean = $!jf_visitorInterface.visit_1($command);
                if ($aBoolean.booleanValue_0()) {
                    $textItem = JR.c('org::allbinary::graphics::form::item::CommandTextItem').new.jinit_CommandTextItem_5($command, JR.c('javax::microedition::lcdui::ImageItem').jsget_LAYOUT_DEFAULT, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING, $backgroundBasicColor, $foregroundBasicColor);
                    $!jf_list.add_1($textItem);
                }
            }
        }
        }
        my $textItemArray = JR.newArray($!jf_list.size_0(), Any);
        my $size2 = $textItemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size2); JR.inc('INT', $index, 1)) {
            $textItemArray[$index] = $!jf_list.jf_objectArray[$index];
        }
        }
        return $textItemArray;
    }
}


JR.register('org::allbinary::graphics::form::item::CommandTextItemArrayFactory', org::allbinary::graphics::form::item::CommandTextItemArrayFactory);

