/// <summary>
/// [cronus-table-extensions]
/// Modules: 
/// </summary>
tableextension 5407872 "BET FN Phys Invt Rcpt Ln Ext" extends "Phys. Invt. Record Line"
{
    // Fashion BEM,[consignment]
    // 
    //                                                 - GetVariant_FN
    //                                                 - CheckChangeOK_FN
    //                                                 - GetEANValues_FN
    //                                                 - GetEAN_FN
    //                                       - FN-Event "OnAfterInitItemNo_FN" eingefügt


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
            ToolTip = 'Specifies the Ident Numbers Type.';
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by BET FN Ident Nos Type Enum (field 5079206). Use the new Enum field for extensibility.';
            ObsoleteTag = '27.0';

            trigger OnValidate()
            var
                Item: Record Item;
                ItemCat_LT: Record "Item Category";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
                        Item.Get("Item No.");
                    TestField("BET FN Identification Nos Type", Item."BET FN Identification Nos Type");
                end else
                    if "BET FN Item Category Code" <> '' then begin
                        ItemCat_LT.Get("BET FN Item Category Code");
                        TestField("BET FN Identification Nos Type", ItemCat_LT."BET FN Def Ident No Type");
                    end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
        }
        field(5079206; "BET FN Ident Nos Type Enum"; Enum "BET FN Identification Nos Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Ident Numbers Type';
            ToolTip = 'Specifies the Ident Numbers Type.';
            AllowInCustomizations = AsReadWrite;

            trigger OnValidate()
            var
                Item: Record Item;
                ItemCat_LT: Record "Item Category";
            begin
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                if ("Item No." <> '') then begin
                    if Item."No." <> "Item No." then
                        Item.Get("Item No.");

                    TestField("BET FN Ident Nos Type Enum", Item."BET FN Ident Nos Type Enum");
                end else
                    if "BET FN Item Category Code" <> '' then begin
                        ItemCat_LT.Get("BET FN Item Category Code");
                        TestField("BET FN Ident Nos Type Enum", ItemCat_LT."BET FN Def Ident Nos Type Enum");
                    end;
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension                    
            end;
        }
        field(5079205; "BET FN Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
            trigger OnValidate()
            var
                SizesAssi_LT: Record "BET FN Sizes Assigned";
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if (CurrFieldNo = FieldNo("BET FN Size Run")) and ("BET FN Size Run" <> xRec."BET FN Size Run") then begin
                    TestField("Lot No.", '');
                    TestField("Serial No.", '');
                    TestField("BET FN GTIN Code", '');
                end;

                if "BET FN Size Run" <> '' then begin
                    SizesAssi_LT.Reset();
                    SizesAssi_LT.SetRange("Size Run", "BET FN Size Run");
#pragma warning disable LC0068 // TODO: - refactor Code in TableExtension
                    if SizesAssi_LT.Find('-') and (SizesAssi_LT.Next() = 0) then
#pragma warning restore LC0068 // TODO: - refactor Code in TableExtension
                        Validate("BET FN Size", SizesAssi_LT.Size);
                end;
                PhysInvtRecordLineFunc_LC.GetVariant_FN(Rec);
                PhysInvtRecordLineFunc_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079207; "BET FN Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("BET FN Size Run"));
            ToolTip = 'Specifies the Size.';
            trigger OnValidate()
            var
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if (CurrFieldNo = FieldNo("BET FN Size")) and ("BET FN Size" <> xRec."BET FN Size") then begin
                    TestField("Lot No.", '');
                    TestField("Serial No.", '');
                    TestField("BET FN GTIN Code", '');
                end;

                PhysInvtRecordLineFunc_LC.GetVariant_FN(Rec);
                PhysInvtRecordLineFunc_LC.CheckChangeOK_FN(Rec, xRec);
            end;
        }
        field(5079215; "BET FN Colour"; Code[35])
        {
            DataClassification = CustomerContent;
            Caption = 'Colour Code';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
            trigger OnValidate()
            var
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if (CurrFieldNo = FieldNo("BET FN Colour")) and ("BET FN Colour" <> xRec."BET FN Colour") then begin
                    TestField("Lot No.", '');
                    TestField("Serial No.", '');
                    TestField("BET FN GTIN Code", '');
                end;

                PhysInvtRecordLineFunc_LC.GetVariant_FN(Rec);
                PhysInvtRecordLineFunc_LC.CheckChangeOK_FN(Rec, xRec);
            end;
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
            TableRelation = if ("Item No." = const('')) "BET FN EAN" else
            "BET FN EAN".Code where("Item No." = field("Item No."));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the EAN Code.';
            ObsoleteState = Pending;
            ObsoleteReason = '#38558: replaced by BET FN GTIN Code. Switch to the new field immediately.';
            ObsoleteTag = '26.3';

            trigger OnValidate()
            var
                PhysInvtRecordLineFunc_LC: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if "BET FN EAN Code" <> '' then
                    PhysInvtRecordLineFunc_LC.GetGTINValues("BET FN EAN Code", Rec);
            end;
        }
        field(5079236; "BET FN GTIN Code"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'GTIN';
            TableRelation = if ("Item No." = const('')) "Item Reference"."Reference No." where("Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN")) else
            "Item Reference"."Reference No." where("Item No." = field("Item No."), "Reference Type" = filter("BET FN GTIN" | "BET FN Lot GTIN"));
            ValidateTableRelation = false;
            ToolTip = 'Specifies the GTIN Code.';

            trigger OnValidate()
            var
                BETFNPhysInvtRecLnFunc: Codeunit "BET FN Phys Invt Rec Ln Func";
            begin
                if Rec."BET FN GTIN Code" <> '' then
                    BETFNPhysInvtRecLnFunc.GetGTINValues(Rec."BET FN GTIN Code", Rec);
            end;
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
            ToolTip = 'Specifies if the line has an error.';
        }
        field(5079223; "BET FN Error Text"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Fehlertext';
            ToolTip = 'Specifies the Error Text.';
        }
        field(5079224; "BET FN Loc Code Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(5079225; "BET FN Quantity Phys Invt File"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity (Phys. Invt. File)';
            ToolTip = 'Specifies the Quantity.';
        }
        field(5079226; "BET FN EAN Code Phys Invt File"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'EAN Code (Phys. Invt. File)';
            ToolTip = 'Specifies the EAN-Code.';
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
            Caption = 'Farbtext';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079229; "BET FN Import Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Import Type';
            OptionCaption = ' ,Import File,Purch. Receipt,INVRPT';
            OptionMembers = " ","Import File","Purch. Receipt",INVRPT;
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
            ToolTip = 'Calculates the No. 2. based on No.';
            Editable = false;
            FieldClass = FlowField;
        }
        #region [consignment]
        field(5407700; "BET FN Retail Consignment Type"; Enum "BET FN Retail Consignment Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Retail Consignment Type';
        }
        #endregion [consignment]
        #region FN BEM
        field(5407890; "BET FN Recording Fingerprint"; Code[60])
        {
            DataClassification = CustomerContent;
            Caption = 'Recording Fingerprint';
            ToolTip = 'Specifies the Recording Fingerprint.';
        }
        field(5407891; "BET FN Orig Data PhysInvt File"; Code[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Orig. Data (Phys. Inv. File)';
            ToolTip = 'Specifies the Origin Data.';
        }
        field(5407892; "BET FN User Recorded"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Recorded by';
            ToolTip = 'Specifies the User.';
        }
        #endregion FN BEM
    }

}
