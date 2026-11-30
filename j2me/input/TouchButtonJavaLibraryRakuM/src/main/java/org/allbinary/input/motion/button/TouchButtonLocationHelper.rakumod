# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
use v6.d;
need JR;
need java::lang::Object;
my $jci_TouchButtonLocationHelper;

class org::allbinary::input::motion::button::TouchButtonLocationHelper is java::lang::Object {
    has $.jf_totalColumns is rw = 0;
    has $.jf_totalRows is rw = 0;
    has $.jf_columnsRemainder is rw = 0;
    has $.jf_rowsRemainder is rw = 0;
    has $.jf_columnsRemainderHalf is rw = 0;
    has $.jf_rowsRemainderHalf is rw = 0;

    submethod TWEAK() { $jci_TouchButtonLocationHelper or org::allbinary::input::motion::button::TouchButtonLocationHelper.jclinit; }

    method jclinit() {
        return if $jci_TouchButtonLocationHelper;
        $jci_TouchButtonLocationHelper = True;
    }

    method initFields_TouchButtonLocationHelper() {
        self;
    }
    method jinit_TouchButtonLocationHelper_0() {
        self.jinit_Object_0();
        self.initFields_TouchButtonLocationHelper();
        my $buttonSize = JR.c('org::allbinary::input::motion::button::CommonButtons').getInstance_0().jf_STANDARD_BUTTON_SIZE;
        my $displayInfo = JR.c('org::allbinary::graphics::displayable::DisplayInfoSingleton').getInstance_0();
        $!jf_totalColumns = JR.c('java::lang::Math').round_1(JR.f32(JR.ddiv(JR.f32($displayInfo.getLastWidth_0()), JR.f32($buttonSize))));
        $!jf_totalRows = JR.c('java::lang::Math').round_1(JR.f32(JR.ddiv(JR.f32($displayInfo.getLastHeight_0()), JR.f32($buttonSize))));
        $!jf_columnsRemainder = JR.irem($displayInfo.getLastWidth_0(), $buttonSize);
        $!jf_columnsRemainderHalf = (JR.shr($!jf_columnsRemainder, 1));
        $!jf_rowsRemainder = JR.irem($displayInfo.getLastHeight_0(), $buttonSize);
        $!jf_rowsRemainderHalf = (JR.shr($!jf_rowsRemainder, 1));
        self;
    }
    method getTotalColumns_0() {
        return $!jf_totalColumns;
    }
    method getTotalRows_0() {
        return $!jf_totalRows;
    }
    method getColumnsRemainder_0() {
        return $!jf_columnsRemainder;
    }
    method getRowsRemainder_0() {
        return $!jf_rowsRemainder;
    }
    method getColumnsRemainderHalf_0() {
        return $!jf_columnsRemainderHalf;
    }
    method getRowsRemainderHalf_0() {
        return $!jf_rowsRemainderHalf;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('totalColumns: ');
        $stringBuffer.appendint_1($!jf_totalColumns);
        $stringBuffer.append_1(' totalRows: ');
        $stringBuffer.appendint_1($!jf_totalRows);
        $stringBuffer.append_1(' columnsRemainder: ');
        $stringBuffer.appendint_1($!jf_columnsRemainder);
        $stringBuffer.append_1(' rowsRemainder: ');
        $stringBuffer.appendint_1($!jf_rowsRemainder);
        $stringBuffer.append_1(' columnsRemainderHalf: ');
        $stringBuffer.appendint_1($!jf_columnsRemainderHalf);
        $stringBuffer.append_1(' rowsRemainderHalf: ');
        $stringBuffer.appendint_1($!jf_rowsRemainderHalf);
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::input::motion::button::TouchButtonLocationHelper', org::allbinary::input::motion::button::TouchButtonLocationHelper);

