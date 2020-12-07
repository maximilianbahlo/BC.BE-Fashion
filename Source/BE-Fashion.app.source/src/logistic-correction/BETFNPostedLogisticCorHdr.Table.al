/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
table 5407655 "BET FN Posted Logistic Cor Hdr"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 2 No. Series, Feld 901 Source No. Series

    Caption = 'Posted Logistic Correction Header';
    DrillDownPageID = "BET FN Posted Logistic Cors";
    LookupPageID = "BET FN Posted Logistic Cors";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(3; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location WHERE("BET FN Active" = CONST(true));
        }
        field(5; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(6; "Entry Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry Type';
            OptionCaption = 'Positive Adjmt.,Negative Adjmt.';
            OptionMembers = "Positive Adjmt.","Negative Adjmt.";
        }
        field(7; "Document Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Date';
        }
        field(8; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(9; "Creation Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Time';
        }
        field(10; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Errichtet von';
        }
        field(11; "Reason Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reason Code';
            TableRelation = "Reason Code";
        }
        field(12; "Gen. Bus. Posting Group"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Gen. Bus. Posting Group';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Gen. Business Posting Group";
        }
        field(13; "Dimension Set ID"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;
        }
        field(14; "Shortcut Dimension 1 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(15; "Shortcut Dimension 2 Code"; Code[20])
        {
            DataClassification = CustomerContent;
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(50; "Qty. Positive Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Posted Logistic Cor Ln".Quantity WHERE("Document No." = FIELD("No."),
                                                                            "Entry Type" = CONST("Positive Adjmt.")));
            Caption = 'Qty. Positive Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Qty. Negative Adjustment"; Decimal)
        {

            BlankZero = true;
            CalcFormula = Sum("BET FN Posted Logistic Cor Ln".Quantity WHERE("Document No." = FIELD("No."),
                                                                            "Entry Type" = CONST("Negative Adjmt.")));
            Caption = 'Qty. Negative Adjustment';
            DecimalPlaces = 0 : 2;
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(101; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
        }
        field(102; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
        }
        field(900; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(901; "Source No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(902; "Posted Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Date';
        }
        field(903; "Posted Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Posted Time';
        }
        field(904; "Posted by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Posted by User';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PostedLogCorrectionLine_LT: Record "BET FN Posted Logistic Cor Ln";
    begin
        PostedLogCorrectionLine_LT.Reset();
        PostedLogCorrectionLine_LT.SetRange("Document No.", "No.");
        PostedLogCorrectionLine_LT.DeleteAll(true);
    end;

    trigger OnInsert()
    begin
        "Posted Date" := WorkDate();
        "Posted Time" := Time();
        "Posted by User" := UserId();
    end;

    [Scope('OnPrem')]
    procedure ShowDimensions()
    var
        DimMgt_LC: Codeunit DimensionManagement;
    begin
        DimMgt_LC.ShowDimensionSet("Dimension Set ID", StrSubstNo('%1 %2', TableCaption(), "No."));
    end;

    [Scope('OnPrem')]
    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc("Posting Date", "No.");
        NavigateForm.Run();
    end;
}

