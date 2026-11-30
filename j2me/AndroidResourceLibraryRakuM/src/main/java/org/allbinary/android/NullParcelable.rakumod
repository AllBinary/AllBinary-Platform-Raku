# Generated Code Do Not Modify
# package org.allbinary.android
use v6.d;
need JR;
need java::lang::Object;
need android::os::Parcelable;
my $jci_NullParcelable;
my $jsf_NullParcelable__NULL_PARCELABLE = Any;

class org::allbinary::android::NullParcelable is java::lang::Object does android::os::Parcelable {

    submethod TWEAK() { $jci_NullParcelable or org::allbinary::android::NullParcelable.jclinit; }

    method jclinit() {
        return if $jci_NullParcelable;
        $jci_NullParcelable = True;
        $jsf_NullParcelable__NULL_PARCELABLE = JR.c('org::allbinary::android::NullParcelable').new.jinit_NullParcelable_0();
    }
    method jsget_NULL_PARCELABLE() is rw { $jci_NullParcelable or org::allbinary::android::NullParcelable.jclinit; $jsf_NullParcelable__NULL_PARCELABLE }

    method initFields_NullParcelable() {
        self;
    }

    method jinit_NullParcelable_0() {
        self.jinit_Object_0();
        self.initFields_NullParcelable();
        self;
    }
    method describeContents_0() {
        JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
    }
    method writeToParcel_2($dest is copy, $flags is copy) {
    }
}


JR.register('org::allbinary::android::NullParcelable', org::allbinary::android::NullParcelable);

