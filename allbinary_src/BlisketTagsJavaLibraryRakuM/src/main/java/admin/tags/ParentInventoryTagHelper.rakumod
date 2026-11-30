# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
my $jci_ParentInventoryTagHelper;
my $jsf_ParentInventoryTagHelper__instance = Any;

class admin::tags::ParentInventoryTagHelper is java::lang::Object {

    submethod TWEAK() { $jci_ParentInventoryTagHelper or admin::tags::ParentInventoryTagHelper.jclinit; }

    method jclinit() {
        return if $jci_ParentInventoryTagHelper;
        $jci_ParentInventoryTagHelper = True;
        $jsf_ParentInventoryTagHelper__instance = JR.c('admin::tags::ParentInventoryTagHelper').new.jinit_ParentInventoryTagHelper_0();
    }
    method jsget_instance() is rw { $jci_ParentInventoryTagHelper or admin::tags::ParentInventoryTagHelper.jclinit; $jsf_ParentInventoryTagHelper__instance }

    method initFields_ParentInventoryTagHelper() {
        self;
    }

    method jinit_ParentInventoryTagHelper_0() {
        self.jinit_Object_0();
        self.initFields_ParentInventoryTagHelper();
        self;
    }
    method getInstance_0() {
        $jci_ParentInventoryTagHelper or admin::tags::ParentInventoryTagHelper.jclinit;
        return $jsf_ParentInventoryTagHelper__instance;
    }
    method isValid_2($tagClass is copy, $parentTag is copy) {
        if ((!($parentTag).defined)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Must have parent tag.'));
        } elsif ((!(JR.instanceOf($parentTag, JR.c('tags::HelperTag'))))) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Must have at least a ');
            $stringBuffer.append_1('tags.HelperTag');
            $stringBuffer.append_1(' as parent');
            $stringBuffer.append_1('and not: ');
            $stringBuffer.append_1(JR.getClass($parentTag).getName_0());
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1($stringBuffer.toString_0()));
        }
    }
}


JR.register('admin::tags::ParentInventoryTagHelper', admin::tags::ParentInventoryTagHelper);

