/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407570 "BET FN HTTP Setup"
{
    // [be-commerce]
    // 
    // beterna USC 03.07.17 Feld 70953 TableFilter korrigiert (#948)

    Caption = 'HTTP Setup';
    DrillDownPageID = "BET FN Http Setups";
    LookupPageID = "BET FN Http Setups";

    fields
    {
        field(1; "Webshop Channel Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Webshop Channel Code';
            NotBlank = true;
            TableRelation = "BET FN WS Channel";
        }
        field(10; "HTTP Request Password"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Request Password';
        }
        field(11; "HTTP Request URL"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Request Url';
        }
        field(12; "HTTP Request User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'HTTP Request User';
        }
        field(13; "Basic Auth"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Basic Authentication';
        }
        field(16; "Default Windows Auth"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Windows Authentication';
        }
        field(17; "Timeout"; integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Timeout';
            MinValue = 0;
        }
        field(18; "Successful Endpoint Response"; Text[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Successful Endpoint Response';
        }
        field(1000; "Send HTTP Requests"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Send HTTP Requests';
            Editable = true;
        }
        field(1002; "COMMIT Before Sending"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Commit Before Sending';
        }
        field(1003; "Sleep Time between Requests"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Sleep Time between requests (ms)';
        }
        field(1004; "Max No. of HTTP Requests"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Max No. of HTTP Requests per channel';
        }
        field(1005; "Webshop Channel Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN WS Channel".Description WHERE(Code = FIELD("Webshop Channel Code")));
            Caption = 'Webshop Channel Description';
            FieldClass = FlowField;
        }
        field(19; "Update Item Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Item Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(20; "Update Item Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Item Command")));
            Caption = 'Update Item Command';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Update Stock Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Stock Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(22; "Update Stock Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Stock Command")));
            Caption = 'Update Stock Command';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Update Price Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Price Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(24; "Update Price Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Price Command")));
            Caption = 'Update Price Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Update Dyn.Attribute Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Dyn.Attribute Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(26; "Update DynAttribute Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Dyn.Attribute Command")));
            Caption = 'Update DynAttribute Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "Update Brand Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Brand Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(28; "Update Brand Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Brand Command")));
            Caption = 'Update Brand Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; "Update Shop Category Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Shop Category Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(30; "Update Shop Cat. Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Shop Category Command")));
            Caption = 'Update Shop Cat. Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Update Contact Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Contact Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(32; "Update Contact Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Contact Command")));
            Caption = 'Update Contact Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Update Sale Cancel Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Cancel Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(34; "Update Sale Cancel Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Cancel Command")));
            Caption = 'Update Sale Cancel Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(35; "Update Sale Cancel Res.Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Cancel Res.Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(36; "Update Sale Canc.ResCommand LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Cancel Res.Command")));
            Caption = 'Update Sale Canc.ResCommand LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(37; "Update Sale Shipped Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Shipped Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(38; "Update Sale Shipped Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Shipped Command")));
            Caption = 'Update Sale Shipped Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(39; "Update Sale Return Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Return Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(40; "Update Sale Return Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Return Command")));
            Caption = 'Update Sale Return Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(41; "Update Voucher Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Voucher Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(42; "Update Voucher Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Voucher Command")));
            Caption = 'Update Voucher Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(43; "Update Discount Reason Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Discount Reason Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(44; "Update Disc. Reason Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Discount Reason Command")));
            Caption = 'Update Disc. Reason Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(45; "Update CreditMemo Post Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update CreditMemo Post Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(46; "Update Cred.MemoPostCommand LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update CreditMemo Post Command")));
            Caption = 'Update Cred.MemoPostCommand LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(47; "Activate Item Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Item Request';
        }
        field(48; "Activate Stock Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Stock Request';
        }
        field(49; "Activate Price Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Price Request';
        }
        field(50; "Activate Dyn.Attribute Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Dyn.Attribute Request';
        }
        field(51; "Activate Brand Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Brand Request';
        }
        field(52; "Activate ShopCategory Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate ShopCategory Request';
        }
        field(53; "Activate Contact Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Contact Request';
        }
        field(54; "Activate Sales Cancel Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sales Cancel Request';
        }
        field(55; "Activate SaleCancReset Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate SaleCancReset Request';
        }
        field(56; "Activate Sale Shipped Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sale Shipped Request';
        }
        field(57; "Activate Sale Return Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sale Return Request';
        }
        field(58; "Activate Voucher Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Voucher Request';
        }
        field(59; "Activate Disc.Reason Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Disc.Reason Request';
        }
        field(60; "Activate Credit Memo Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Credit Memo Request';
        }
        field(61; "Update Stock Doc. Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Stock Doc. Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(62; "Update Stock Doc. Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Stock Doc. Command")));
            Caption = 'Update Stock Doc. Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Activate Stock Doc. Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Stock Doc. Request';
        }
        field(64; "Update Freetext Attr. Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Freetext Attr. Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(65; "Update FreetextAttr.Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Freetext Attr. Command")));
            Caption = 'Update FreetextAttr.Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(66; "Activate Freetext Attr.Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Freetext Attr.Request';
        }
        field(67; "Update Web Doc Process Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Web Doc Process Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(68; "Update Web Doc Process Com. LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Web Doc Process Command")));
            Caption = 'Update Web Doc Process Com. LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(69; "Activate Web Doc Process Req."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Web Doc Process Req.';
        }
        field(70; "Update Location Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Location Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(71; "Update Location Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Location Command")));
            Caption = 'Update Location Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(72; "Activate Location Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Location Request';
        }
        field(73; "Update Sale Invoiced Command"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Update Sale Invoiced Command';
            TableRelation = "BET FN HTTP Request Command".Request;
        }
        field(74; "Update SaleInvoiced Command LU"; Text[250])
        {

            CalcFormula = Lookup("BET FN HTTP Request Command"."Request Command" WHERE(Request = FIELD("Update Sale Invoiced Command")));
            Caption = 'Update SaleInvoiced Command LU';
            Editable = false;
            FieldClass = FlowField;
        }
        field(75; "Activate Sale Invoiced Request"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Activate Sale Invoiced Request';
        }

    }

    keys
    {
        key(Key1; "Webshop Channel Code")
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

