# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graphics::paint::Paintable;
my $jci_TouchButtonsMappingPaintable;

class org::allbinary::input::motion::button::TouchButtonsMappingPaintable is org::allbinary::graphics::paint::Paintable {
    has $.jf_logUtil is rw = Any;
    has $.jf_foregroundColor is rw = 0;
    has $.jf_paintableTable is rw = Any;
    has $.jf_touchButtonLocationHelper is rw = Any;

    submethod TWEAK() { $jci_TouchButtonsMappingPaintable or org::allbinary::input::motion::button::TouchButtonsMappingPaintable.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonsMappingPaintable;
        $jci_TouchButtonsMappingPaintable = True;
        org::allbinary::graphics::paint::Paintable.jclinit;
    }

    method initFields_TouchButtonsMappingPaintable() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_paintableTable = JR.newArray2(0, 0, Any);
        $!jf_touchButtonLocationHelper = JR.c('org::allbinary::input::motion::button::TouchButtonLocationHelper').new.jinit_TouchButtonLocationHelper_0();
        self;
    }
    method jinit_TouchButtonsMappingPaintable_1($basicColor is copy) {
        self.jinit_Paintable_0();
        self.initFields_TouchButtonsMappingPaintable();
        $!jf_foregroundColor = $basicColor.intValue_0();
        self.init_0();
        self;
    }
    method init_0() {
        {
            $!jf_paintableTable = self.createPaintableTable_0();
            CATCH { default {
                my $jcaughtN69926 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69926, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69926;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'updateRectangle', $e);
                } else {
                    JR.throw($jcaughtN69926);
                }
            } }
        }
    }
    method createPaintableTable_0() {
        my $totalColumns = $!jf_touchButtonLocationHelper.getTotalColumns_0();
        my $totalRows = $!jf_touchButtonLocationHelper.getTotalRows_0();
        my $paintableTable = JR.newArray2($totalColumns, $totalRows, Any);
        my $cellPositionFactory = JR.c('org::allbinary::graphics::CellPositionFactory').getInstance_0();
        my $commonButtons = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0();
        {
            my $index = JR.i32($totalColumns - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            {
                my $rowIndex = JR.i32($totalRows - 1);
                loop (; ($rowIndex >= 0); JR.inc('INT', $rowIndex, -1)) {
                $!jf_paintableTable[$index][$rowIndex] = JR.c('org::allbinary::input::motion::button::TouchButton').createButton_6(JR.c('org::allbinary::input::motion::button::BasicTouchInputFactory').getInstance_0().jf_NONE, JR.c('org::allbinary::input::motion::button::TouchButtonBlankResource').getInstance_0(), $commonButtons.jf_NORMAL_BUTTON, $cellPositionFactory.getInstanceColRow_2($index, $rowIndex), $!jf_touchButtonLocationHelper.getColumnsRemainderHalf_0(), $!jf_touchButtonLocationHelper.getRowsRemainderHalf_0());
            }
            }
        }
        }
        return $paintableTable;
    }
    method paint_1($graphics is copy) {
        my $totalColumns = $!jf_touchButtonLocationHelper.getTotalColumns_0();
        my $totalRows = $!jf_touchButtonLocationHelper.getTotalRows_0();
        {
            my $index = JR.i32($totalColumns - 1);
            loop (; ($index >= 0); JR.inc('INT', $index, -1)) {
            {
                my $rowIndex = JR.i32($totalRows - 1);
                loop (; ($rowIndex >= 0); JR.inc('INT', $rowIndex, -1)) {
                $!jf_paintableTable[$index][$rowIndex].paint_1($graphics);
            }
            }
        }
        }
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonsMappingPaintable', org::allbinary::input::motion::button::TouchButtonsMappingPaintable);

