# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface;
my $jci_TransactionResult;

class org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult is java::lang::Object does org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResultInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_keyValuePairs is rw = Any;
    has $.jf_result is rw = Any;

    submethod TWEAK() { $jci_TransactionResult or org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult.jclinit; }

    method jclinit() {
        return if $jci_TransactionResult;
        $jci_TransactionResult = True;
    }

    method initFields_TransactionResult() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    multi method jinit_TransactionResult_1($result is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_TransactionResult();
        {
            $!jf_result = $result;
            my $tokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_AMPERSAND);
            my $tokens = $tokenizer.getTokensFromString_2($result, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
            my $tokenizer2 = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_EQUALS);
            my $hashtable = $tokenizer2.getTokens_1($tokens);
            $!jf_keyValuePairs.putAll_1($hashtable);
            CATCH { default {
                my $jcaughtN69573 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69573, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69573;
            my $exceptionMessage = 'TransactionResult Constructor Failed';
            $!jf_logUtil.putF_3($exceptionMessage, self, $!jf_commonStrings.jf_CONSTRUCTOR);
                } else {
                    JR.throw($jcaughtN69573);
                }
            } }
        }
        self;
    }
    multi method jinit_TransactionResult_1($keyValuePairs is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_TransactionResult();
        $keyValuePairs = $keyValuePairs;
        $!jf_result = 'Needs to have the hashmap converted to string for other constructor';
        self;
    }
    method toString_0() {
        return $!jf_result;
    }
    method toHashMap_0() {
        return $!jf_keyValuePairs;
    }
    method getAllPossibleKeys_0() {
        my $paymentTransactionKeysFactory = JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0();
        my $verisignResponseKeys = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_RESULT.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_PNREF.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_RESPMSG.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_AUTHCODE.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_AVSADDR.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_AVSZIP.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_ORIGRESULT.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_STATUS.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_FRAUDCODE.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_FRAUDMSG.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_ERRCODE.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_SCORE.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_REASON1.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_REASON2.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_REASON3.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_EXCEPTION1.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_EXCEPTION2.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_EXCEPTION3.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_EXCEPTION4.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_EXCEPTION5.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_EXCEPTION6.toString_0());
        $verisignResponseKeys.add_1($paymentTransactionKeysFactory.jf_EXCEPTION7.toString_0());
        return $verisignResponseKeys;
    }
    method getValues_0() {
        my $keyVector = self.getAllPossibleKeys_0();
        my $valueVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $keyVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $key = $keyVector.get_1($i);
            if ($!jf_keyValuePairs.containsKey_1($key)) {
                $valueVector.add_1($!jf_keyValuePairs.get_1($key));
            } else {
                my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
                $valueVector.add_1($stringUtil.jf_EMPTY_STRING);
            }
        }
        }
        return $valueVector;
    }
    method getPnRef_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_PNREF.toString_0());
    }
    method getRespMsg_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_RESPMSG.toString_0());
    }
    method getResult_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_RESULT.toString_0());
    }
    method getScore_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_SCORE.toString_0());
    }
    method getStatus_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_STATUS.toString_0());
    }
    method getFraudCode_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_FRAUDCODE.toString_0());
    }
    method getFraudMsg_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_FRAUDMSG.toString_0());
    }
    method getOrigResult_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_ORIGRESULT.toString_0());
    }
    method getAvsAddr_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_AVSADDR.toString_0());
    }
    method getAvsZip_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_AVSZIP.toString_0());
    }
    method getErrCode_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_ERRCODE.toString_0());
    }
    method getException1_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_EXCEPTION1.toString_0());
    }
    method getException2_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_EXCEPTION2.toString_0());
    }
    method getException3_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_EXCEPTION3.toString_0());
    }
    method getException4_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_EXCEPTION4.toString_0());
    }
    method getException5_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_EXCEPTION5.toString_0());
    }
    method getException6_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_EXCEPTION6.toString_0());
    }
    method getException7_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_EXCEPTION7.toString_0());
    }
    method getReason1_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_REASON1.toString_0());
    }
    method getReason2_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_REASON2.toString_0());
    }
    method getReason3_0() {
        return $!jf_keyValuePairs.get_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::transaction::PaymentTransactionKeysFactory').getInstance_0().jf_REASON3.toString_0());
    }
}


JR.register('org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult', org::allbinary::business::user::commerce::money::payment::gateway::transaction::TransactionResult);

