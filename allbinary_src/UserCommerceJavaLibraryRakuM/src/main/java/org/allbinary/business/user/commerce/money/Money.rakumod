# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money
use v6.d;
need JR;
need java::lang::Object;
my $jci_Money;

class org::allbinary::business::user::commerce::money::Money is java::lang::Object {
    has $.jf_units is rw = Any;
    has $.jf_DEFAULT_CURRENCY is rw = Any;

    submethod TWEAK() { $jci_Money or org::allbinary::business::user::commerce::money::Money.jclinit; }

    method jclinit() {
        return if $jci_Money;
        $jci_Money = True;
    }

    method initFields_Money() {
        $!jf_DEFAULT_CURRENCY = 'USD';
        self;
    }
    multi method jinit_Money_1($money is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::commerce::money::Money')) }) {
        self.jinit_Object_0();
        self.initFields_Money();
        $!jf_units = $money.getUnits_0();
        self;
    }
    method jinit_Money_0() {
        self.jinit_Object_0();
        self.initFields_Money();
        $!jf_units = 0;
        self;
    }
    multi method jinit_Money_1($usDollarStr is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_Money();
        if (((($usDollarStr).defined) && JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isNumber_1($usDollarStr))) {
            $!jf_units = self.convertUsdToUnits_1($usDollarStr);
        }
        self;
    }
    multi method jinit_Money_1(Int $units is copy) {
        self.jinit_Object_0();
        self.initFields_Money();
        $!jf_units = $units;
        self;
    }
    method isValid_0() {
        if ((((($!jf_units).defined) && ($!jf_units.longValue_0() > 0)) && ($!jf_units.longValue_0() < JR.c('java::lang::Long').jsget_MAX_VALUE))) {
            return True;
        } else {
            return False;
        }
    }
    multi method add_1($moreMoney is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::commerce::money::Money')) }) {
        self.add_1($moreMoney.toString_0());
    }
    multi method add_1($usDollarStr is copy where { !.defined || $_ ~~ Str }) {
        $!jf_units = JR.i64($!jf_units.longValue_0() + self.convertUsdToUnits_1($usDollarStr));
    }
    method subtract_1($usDollarStr is copy) {
        $!jf_units = JR.i64($!jf_units.longValue_0() - self.convertUsdToUnits_1($usDollarStr));
    }
    multi method multiply_1($multiplier is copy where { !.defined || JR.instanceOf($_, Num) }) {
        $!jf_units = JR.f32(JR.f32(JR.f32($!jf_units.longValue_0()) * $multiplier.floatValue_0())).longValue_0();
    }
    multi method multiply_1(Int $multiplier is copy) {
        $!jf_units = JR.i64($!jf_units.longValue_0() * $multiplier);
    }
    method convertUnitsTo_1($currency is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        if (($currency.compareTo_1($!jf_DEFAULT_CURRENCY) == 0)) {
            my $dollar = JR.ldiv($!jf_units.longValue_0(), 100);
            my $cents = JR.i64($!jf_units.longValue_0() - (JR.i64($dollar * 100)));
            $stringBuffer.append_1($dollar.toString_0());
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
            if (($cents < 10)) {
                $stringBuffer.append_1(JR.c('org::allbinary::string::CommonPhoneStrings').getInstance_0().jf_ZERO);
            }
            $stringBuffer.append_1($cents.toString_0());
        }
        return $stringBuffer.toString_0();
    }
    method convertUsdToUnits_1($usDollarStr is copy) {
        my $localUnit = 0;
        my $index = $usDollarStr.indexOf_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP);
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $dollarStr = $stringUtil.jf_EMPTY_STRING;
        my $centsStr = $stringUtil.jf_EMPTY_STRING;
        if (($index < 1)) {
            $dollarStr = JR.newString($usDollarStr);
            $centsStr = '00';
        } else {
            $dollarStr = JR.newString($usDollarStr.substring_2(0, $index));
            $centsStr = JR.newString($usDollarStr.substring_1(JR.i32($index + 1)));
        }
        $localUnit = JR.i64($dollarStr.longValue_0() * 100).longValue_0();
        $localUnit = JR.i64($localUnit + $centsStr.longValue_0());
        return $localUnit;
    }
    method getUnits_0() {
        return $!jf_units.longValue_0();
    }
    method getUnitsLong_0() {
        return $!jf_units;
    }
    method toString_0() {
        return JR.newString(self.convertUnitsTo_1($!jf_DEFAULT_CURRENCY));
    }
}


JR.register('org::allbinary::business::user::commerce::money::Money', org::allbinary::business::user::commerce::money::Money);

