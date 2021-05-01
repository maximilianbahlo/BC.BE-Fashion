/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
table 5407557 "BET FN WS Properties Assigned"
{
    // [be-commerce]
    //   ### Felder 50000..50005 sind ausschließlich für Destination Database::"Gen. Business Posting Group" vorgesehen
    //   ### Felder 50006..50008 sind ausschließlich für Destination Database::"Country" vorgesehen
    // 
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Webshop Properties Assigned';
    DrillDownPageID = "BET FN WS Properties Assgnt";
    LookupPageID = "BET FN WS Properties Assgnt";

    fields
    {
        field(1; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(2; "Source Code 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 1';
            Editable = false;
        }
        field(3; "Source Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 2';
            Editable = false;
        }
        field(4; "Source Code 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Code 3';
            Editable = false;
        }
        field(5; "Destination Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Dest. Type';
            Editable = false;
        }
        field(6; "Destination Code 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dest. Code 1';
            TableRelation = IF ("Destination Type" = CONST(6)) "Customer Price Group".Code
            ELSE
            IF ("Destination Type" = CONST(5138719)) "BET FN Attachment Type".Code
            ELSE
            IF ("Destination Type" = CONST(8)) Language.Code where("BET FN WS Description Language" = const(true))
            ELSE
            IF ("Destination Type" = CONST(9)) "Country/Region".Code
            ELSE
            IF ("Destination Type" = CONST(250)) "Gen. Business Posting Group".Code
            ELSE
            IF ("Destination Type" = CONST(5407559)) "BET FN WS Line Type".Code;
        }
        field(7; "Destination Code 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dest. Code 2';
        }
        field(8; "Destination Code 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dest. Code 3';
        }
        field(1000; "Destination Type Description"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Destination Type")));
            Caption = 'Destination Type Description';
            FieldClass = FlowField;
        }
        field(1001; "Source Type Description"; Text[249])
        {

            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Type")));
            Caption = 'Source Type Description';
            FieldClass = FlowField;
        }
        field(50000; "Freight Charge Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Charge Type';
            OptionCaption = ' ,G/L Account,Resource';
            OptionMembers = " ","G/L Account",Resource;

            trigger OnValidate()
            begin
                if "Freight Charge Type" = "Freight Charge Type"::" " then
                    "Freight Charge No." := '';
            end;
        }
        field(50001; "Freight Charge No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Freight Charge No.';
            TableRelation = IF ("Freight Charge Type" = CONST("G/L Account")) "G/L Account"
            ELSE
            IF ("Freight Charge Type" = CONST(Resource)) Resource;
        }
        field(50002; "Voucher Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Voucher Type';
            OptionCaption = ' ,G/L Account,Resource';
            OptionMembers = " ","G/L Account",Resource;

            trigger OnValidate()
            begin
                if "Voucher Type" = "Voucher Type"::" " then
                    "Voucher No." := '';
            end;
        }
        field(50003; "Voucher No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Voucher No.';
            TableRelation = IF ("Voucher Type" = CONST("G/L Account")) "G/L Account"
            ELSE
            IF ("Voucher Type" = CONST(Resource)) Resource;
        }
        field(50004; "Discount Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Discount Type';
            OptionCaption = ' ,G/L Account,Resource';
            OptionMembers = " ","G/L Account",Resource;

            trigger OnValidate()
            begin
                if "Discount Type" = "Discount Type"::" " then
                    "Discount No." := '';
            end;
        }
        field(50005; "Discount No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Discount No.';
            TableRelation = IF ("Discount Type" = CONST("G/L Account")) "G/L Account"
            ELSE
            IF ("Discount Type" = CONST(Resource)) Resource;
        }
        field(50006; "Customer Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Customer Posting Group";
        }
        field(50007; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
        }
        field(50008; "VAT Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'VAT Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "VAT Business Posting Group";
        }
        field(50009; "Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Customer Price Group';
            TableRelation = "Customer Price Group";
        }
    }

    keys
    {
        key(Key1; "Source Type", "Source Code 1", "Source Code 2", "Source Code 3", "Destination Type", "Destination Code 1", "Destination Code 2", "Destination Code 3")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        TestField("Source Type");
        TestField("Destination Type");
        TestField("Destination Code 1");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

