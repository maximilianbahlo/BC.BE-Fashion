/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
table 5079256 "BET FN Posted Price Mgt Header"
{
    // BEDAV CZ Mai 2013 komplett überarbeitet
    // BEDAV USC 11.06.13 Anpassung für Entwicklungs-DB vorgenommen
    // beterna FD 05.09.18 Kopplung In-Season <> Preisverwaltung
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 4 No. Series

    Caption = 'Posted Price Management';
    DrillDownPageId = "BET FN Posted Price Mgt Lt";
    LookupPageId = "BET FN Posted Price Mgt Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; "Reduction Date"; Date)
        {
            Caption = 'Reduction Date';
            ToolTip = 'Specifies the Reduction Date.';
        }
        field(4; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(5; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description';
        }
        field(6; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(10; "Expected Reduction Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Reduction Amount" where("Document No." = field("No.")));
            Caption = 'Expected Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Expected Reduction Amount.';
        }
        field(11; "Reduction Amount"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Reduction Amount" where("Document No." = field("No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Reduction Amount.';
        }
        field(12; "Expected Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Inventory Sales Value" where("Document No." = field("No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Expected Inventory Sales Value.';
        }
        field(13; "Inventory Sales Value"; Decimal)
        {

            CalcFormula = sum("BET FN Posted Price Mgt Dtl Ln"."Inventory Sales Value" where("Document No." = field("No.")));
            Caption = 'Gross Sales Amount before Reduction';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the sales value of the inventory.';
        }
        field(15; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(16; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
        }
        field(17; "Default Reduction %"; Decimal)
        {
            Caption = 'Default Reduction %';
            MaxValue = 100;
            MinValue = 0;
        }
        field(18; "Use Rounded Prices"; Boolean)
        {
            Caption = 'Use Rounded Prices';
            ToolTip = 'Specifies the value of the Use Rounded Prices field.';
        }
        field(19; "Default Customer Price Group"; Code[10])
        {
            Caption = 'Default Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(20; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(21; "From In-Season Controlling"; Boolean)
        {

            Caption = 'From In-Season Controlling';
            Description = 'beterna FD 05.09.18 Kopplung In-Season <> Preisverwaltung';
        }
        field(22; "Price Correction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Price Correction';
            ToolTip = 'Specifies the price correction.';
        }
        field(5407700; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(5407701; "Source Subtype"; Integer)
        {
            Caption = 'Source Subtype';
        }
        field(5407702; "Source No."; Code[20])
        {
            Caption = 'Source No.';
        }
        field(5407703; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(5407704; "Source Entry No."; Integer)
        {
            Caption = 'Source Entry No.';
        }
        field(5407705; "Rounded Price Code"; Code[10])
        {
            Caption = 'Rounded Price Code';
            TableRelation = "BET FN Rounded Prices Header".Code;
            ToolTip = 'Specifies the value of the Rounded Price Code field.';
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

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField("Posted Retail Price Reductions");
            if NoSeries.AreRelated(FashionSetup_GT."Posted Retail Price Reductions", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Posted Retail Price Reductions";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Posting Date" := WorkDate();
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
}

