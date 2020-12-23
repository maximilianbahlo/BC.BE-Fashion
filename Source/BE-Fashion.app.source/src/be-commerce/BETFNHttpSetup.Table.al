/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407570 "BET FN Http Setup"
{
    // [be-commerce]
    // 
    // beterna USC 03.07.17 Feld 70953 TableFilter korrigiert (#948)

    Caption = 'HTTP Setup';
    DrillDownPageID = "BET FN Http Setup List";
    LookupPageID = "BET FN Http Setup List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
            NotBlank = true;
            TableRelation = "BET FN WS Channel";

            trigger OnValidate()
            begin
                if CalcFields("Webchannel Description") then;
            end;
        }
        field(10; "HTTP-Request Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request Password';
        }
        field(11; "HTTP-Request Url"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request Url';
        }
        field(12; "HTTP-Request User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request User';
        }
        field(13; "HTTP-Request BasicAuth"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request BasicAuth';
        }
        field(14; "HTTP-Request Module"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP-Request Module';
            InitValue = 'DynamicsGate';
        }
        field(15; "Response Filename"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Response Filename';
        }
        field(1000; "Send HTTP-Requests"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Send HTTP-Requests';
            Editable = true;
        }
        field(1002; "COMMIT Befor Send"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'COMMIT Befor Send';
        }
        field(1003; "Sleep Time between requests"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sleep Time between requests (ms)';
        }
        field(1004; "Max No.of http request channel"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Max No. of http request per channel';
        }
        field(1005; "Webchannel Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN WS Channel".Description WHERE(Code = FIELD(Code)));
            Caption = 'Webshop Channel Description';
            FieldClass = FlowField;
        }
        field(70900; "Update Item Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Item Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70901; "Update Item Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Item Command")));
            Caption = 'Update Item Command';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70902; "Update Stock Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Stock Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70903; "Update Stock Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Stock Command")));
            Caption = 'Update Stock Command';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70904; "Update Price Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Price Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70905; "Update Price Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Price Command")));
            Caption = 'Update Price Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70906; "Update Dyn.Attribute Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Dyn.Attribute Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70907; "Update DynAttribute Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Dyn.Attribute Command")));
            Caption = 'Update DynAttribute Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70908; "Update Brand Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Brand Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70909; "Update Brand Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Brand Command")));
            Caption = 'Update Brand Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70910; "Update Store Category Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Store Category Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70911; "Update Store Cat. Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Store Category Command")));
            Caption = 'Update Store Cat. Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70912; "Update Contact Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Contact Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70913; "Update Contact Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Contact Command")));
            Caption = 'Update Contact Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70914; "Update Sale Cancel Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Cancel Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70915; "Update Sale Cancel Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Cancel Command")));
            Caption = 'Update Sale Cancel Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70916; "Update Sale Cancel Res.Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Cancel Res.Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70917; "Update Sale Canc.ResCommand LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Cancel Res.Command")));
            Caption = 'Update Sale Canc.ResCommand LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70918; "Update Sale Shipped Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Shipped Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70919; "Update Sale Shipped Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Shipped Command")));
            Caption = 'Update Sale Shipped Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70920; "Update Sale Return Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Return Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70921; "Update Sale Return Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Return Command")));
            Caption = 'Update Sale Return Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70922; "Update Voucher Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Voucher Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70923; "Update Voucher Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Voucher Command")));
            Caption = 'Update Voucher Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70924; "Update Discount Reason Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Discount Reason Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70925; "Update Disc. Reason Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Discount Reason Command")));
            Caption = 'Update Disc. Reason Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70926; "Update CreditMemo Post Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update CreditMemo Post Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70927; "Update Cred.MemoPostCommand LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update CreditMemo Post Command")));
            Caption = 'Update Cred.MemoPostCommand LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70928; "Activate Item Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Item Request';
        }
        field(70929; "Activate Stock Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Stock Request';
        }
        field(70930; "Activate Price Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Price Request';
        }
        field(70931; "Activate Dyn.Attribute Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Dyn.Attribute Request';
        }
        field(70932; "Activate Brand Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Brand Request';
        }
        field(70933; "Activate StoreCategory Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate StoreCategory Request';
        }
        field(70934; "Activate Contact Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Contact Request';
        }
        field(70935; "Activate Sales Cancel Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sales Cancel Request';
        }
        field(70936; "Activate SaleCancReset Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate SaleCancReset Request';
        }
        field(70937; "Activate Sale Shipped Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sale Shipped Request';
        }
        field(70938; "Activate Sale Return Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sale Return Request';
        }
        field(70939; "Activate Voucher Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Voucher Request';
        }
        field(70940; "Activate Disc.Reason Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Disc.Reason Request';
        }
        field(70941; "Activate Credit Memo Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Credit Memo Request';
        }
        field(70942; "Send Request by EasyLog Import"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Send Request by EasyLog Import';
        }
        field(70943; "Update Stock Doc. Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Stock Doc. Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70944; "Update Stock Doc. Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Stock Doc. Command")));
            Caption = 'Update Stock Doc. Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70945; "Activate Stock Doc. Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Stock Doc. Request';
        }
        field(70946; "Update Freetext Attr. Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Freetext Attr. Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70947; "Update FreetextAttr.Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Freetext Attr. Command")));
            Caption = 'Update FreetextAttr.Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70948; "Activate Freetext Attr.Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Freetext Attr.Request';
        }
        field(70949; "Update Web Doc Process Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Web Doc Process Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70950; "Update Web Doc Process Com. LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Web Doc Process Command")));
            Caption = 'Update Web Doc Process Com. LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70951; "Activate Web Doc Process Req."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Web Doc Process Req.';
        }
        field(70952; "Update Location Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Location Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70953; "Update Location Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Location Command")));
            Caption = 'Update Location Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70954; "Activate Location Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Location Request';
        }
        field(70955; "Update Sale Invoiced Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Invoiced Command';
            TableRelation = "BET FN Http Request Command".Request;
        }
        field(70956; "Update SaleInvoiced Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN Http Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Invoiced Command")));
            Caption = 'Update SaleInvoiced Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70957; "Activate Sale Invoiced Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sale Invoiced Request';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

