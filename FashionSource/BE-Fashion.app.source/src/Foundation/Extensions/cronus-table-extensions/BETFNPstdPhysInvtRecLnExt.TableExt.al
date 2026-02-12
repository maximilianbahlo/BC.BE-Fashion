/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407682 "BET FN Pstd PhysInvtRec Ln Ext" extends "Pstd. Phys. Invt. Record Line"
{
    // Fashion [consignment]
    // 

    fields
    {
        field(5079202; "BET FN Item Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5079204; "BET FN Identification Nos Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            OptionCaption = 'Default,Single Ident,Group Ident,EAN';
            OptionMembers = Default,"Single Ident","Group Ident",EAN;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum (field 5079206). Use the new Enum field for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                IdentNosTypeEnum: Enum "BET FN Identification Nos Type";
            begin
                // Sync old Option field to new Enum field for backward compatibility
#pragma warning disable AL0432
                IdentNosTypeEnum := Enum::"BET FN Identification Nos Type".FromInteger("BET FN Identification Nos Type");
#pragma warning restore AL0432
                "BET FN Ident Nos Type Enum" := IdentNosTypeEnum;
            end;
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            begin
                // Sync new Enum field back to old Option field for backward compatibility
#pragma warning disable AL0432
                "BET FN Identification Nos Type" := "BET FN Ident Nos Type Enum".AsInteger();
#pragma warning restore AL0432
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
        }
        field(5079217; "BET FN Statistic Colour Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Statistic Colour Code';
            Editable = false;
            TableRelation = "BET FN Statistic Colour";
        }
        field(5079220; "BET FN EAN Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN".Code where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079236; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = "Item Reference"."Reference No." where("Item No." = field("Item No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
        }
        field(5079221; "BET FN Created From User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created from User';
            ObsoleteState = Removed;
            ObsoleteReason = '#15009 Removed - field will be replaced with System field';
            ObsoleteTag = '22.4';
        }
        field(5079222; "BET FN Has Error"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Has Error';
            Editable = false;
        }
        field(5079223; "BET FN Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Fehlertext';
        }
        field(5079224; "BET FN Loc Code Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(5079225; "BET FN Quantity Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity (Phys. Invt. File)';
        }
        field(5079226; "BET FN EAN Code Phys Invt File"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code (Phys. Invt. File)';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code Phys Inv File. Switch to the new field immediately.';
            ObsoleteTag = '26.3';
        }
        field(5079237; "BET FN GTIN Code Phys Inv File"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN (Phys. Invt. File)';
            ToolTip = 'Specifies the GTIN that has been recorded with the phys. inventory file.';
        }
        field(5079227; "BET FN Inventory Zone"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Inventory Zone';
        }
        field(5079228; "BET FN Colour Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field("BET FN Colour")));
            Caption = 'Colour Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "BET FN Import Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Type';
            OptionCaption = ' ,Import File';
            OptionMembers = " ","Import File";
        }
        field(5079230; "BET FN Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(5079231; "BET FN Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
        }
        field(5079232; "BET FN Source No"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(5079233; "BET FN Source Line No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Line No.';
        }
        field(5079234; "BET FN Source Subline No"; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Subline No.';
        }
        field(5079235; "BET FN No 2"; Code[20])
        {

            CalcFormula = lookup(Item."No. 2" where("No." = field("Item No.")));
            Caption = 'No. 2';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. 2.';
        }
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
    }
}
