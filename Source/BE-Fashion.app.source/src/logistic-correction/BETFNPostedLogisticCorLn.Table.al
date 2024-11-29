/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
table 5407656 "BET FN Posted Logistic Cor Ln"
{
    // BEDAV FD 29.04.16  - Feldlõnge neues Farbdatenmodell Colour Code10 -> Code35
    // BEDAV USC 19.01.17 - Feldlänge von Colour Text Text30=>Text50 (#823)
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Posted Logistic Correction Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "BET FN Posted Logistic Cor Hdr";
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            Editable = false;
        }
        field(4; "Entry Type"; Option)
        {
            Caption = 'Entry Type';
            OptionCaption = 'Positive Adjmt.,Negative Adjmt.';
            OptionMembers = "Positive Adjmt.","Negative Adjmt.";
            ToolTip = 'Specifies the Entry Type.';
        }
        field(5; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
        }
        field(6; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Variant Code.';
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(8; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            ToolTip = 'Specifies the Quantity.';
        }
        field(9; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = if ("Item No." = filter(<> '')) "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."))
            else
            if ("Item No." = filter('')) "BET FN Size Runs Total";
            ToolTip = 'Specifies the Size Run.';
        }
        field(10; Size; Code[10])
        {
            Caption = 'Size Code';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Size.';
        }
        field(11; Colour; Code[35])
        {
            Caption = 'Colour Code';
            Description = 'BEDAV FD 29.04.16';
            TableRelation = "BET FN Colours Assigned"."Colour Code" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Colour.';
        }
        field(12; "Colour Text"; Text[50])
        {

            CalcFormula = lookup("BET FN Colours Assigned"."Colour Description" where("Item No." = field("Item No."),
                                                                                "Colour Code" = field(Colour)));
            Caption = 'Colour Description';
            Description = 'BEDAV USC 19.01.17 Text30=>Text50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Colour Text.';
        }
        field(13; "Vendor Item No."; Text[50])
        {

            CalcFormula = lookup(Item."Vendor Item No." where("No." = field("Item No.")));
            Caption = 'Vendor Item No.';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Vendor Item No.';
        }
        field(14; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Item Description.';
        }
        field(15; "EAN-Code"; Code[20])
        {
            Caption = 'EAN Code';
            TableRelation = "BET FN EAN";
            ToolTip = 'Specifies the EAN Code.';
        }
        field(16; "Reason Code"; Code[10])
        {
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
            ToolTip = 'Specifies the Reason Code.';
        }
        field(17; "Reason Description"; Text[100])
        {

            CalcFormula = lookup("Reason Code".Description where(Code = field("Reason Code")));
            Caption = 'Reason Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Reason Description.';
        }
        field(18; "Item No. 2"; Code[20])
        {
            Caption = 'Item No. 2';
            ToolTip = 'Specifies the Item No. 2.';
        }
        field(19; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(20; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
            ToolTip = 'Specifies the General Business Posting Group.';
        }
        field(21; "Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Cost (LCY)';
            ToolTip = 'Specifies the Unit Cost (LCY).';
        }
        field(22; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(23; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            ToolTip = 'Specifies the Shortcut Dimension 1 Code.';
        }
        field(24; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            ToolTip = 'Specifies the Shortcut Dimension 2 Code.';
        }
        field(25; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
        #region [pmde]
        field(26; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            Description = 'beterna THK 06.05.2020';
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));

            trigger OnValidate()
            begin
                // beterna THK 06.05.20
                if "Zone Code" <> xRec."Zone Code" then
                    "Bin Code" := '';
            end;
        }
        field(27; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            Description = 'beterna THK 06.05.2020';
            TableRelation = if ("Zone Code" = filter(<> '')) Bin.Code where("Location Code" = field("Location Code"),
                                                                          "Zone Code" = field("Zone Code"))
            else
            if ("Zone Code" = filter('')) Bin.Code where("Location Code" = field("Location Code"));

            trigger OnValidate()
            var
                Bin_LT: Record Bin;
            begin
                // beterna THK 06.05.20
                if "Bin Code" <> xRec."Bin Code" then
                    if Bin_LT.Get("Location Code", "Bin Code") then
                        "Zone Code" := Bin_LT."Zone Code";
            end;
        }
        #endregion [pmde]
        field(100; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(103; "Source Line No."; Integer)
        {
            BlankZero = true;
            Caption = 'Source Line No.';
            Editable = false;
        }
        field(900; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(901; "Source Document Line No."; Integer)
        {
            Caption = 'Source Document Line No.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.ShowDimensionSet("Dimension Set ID", CopyStr(StrSubstNo('%1 %2 %3', TableCaption(), "Document No.", "Line No."), 1, 250));
    end;

    procedure CalcCosts()
    var
        ItemJnlLine: Record "Item Journal Line";
        UnknownEntryTypeErr: Label 'Unknown Entry Type.';
    begin
        TestField("Item No.");


        ItemJnlLine.Init();

        case "Entry Type" of
            "Entry Type"::"Positive Adjmt.":
                ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Positive Adjmt.";
            "Entry Type"::"Negative Adjmt.":
                ItemJnlLine."Entry Type" := ItemJnlLine."Entry Type"::"Negative Adjmt.";
            else
                Error(UnknownEntryTypeErr);
        end;

        ItemJnlLine.Validate("Item No.", "Item No.");
        ItemJnlLine.Validate("Variant Code", "Variant Code");
        ItemJnlLine.Validate("Location Code", "Location Code");

        //TODO Validate("Unit Amount",ItemJnlLine."Unit Amount");
        Validate("Unit Cost (LCY)", ItemJnlLine."Unit Cost");
    end;
}

