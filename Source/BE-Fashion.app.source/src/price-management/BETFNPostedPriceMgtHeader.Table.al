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
    DrillDownPageID = "BET FN Posted Price Mgt Lt";
    LookupPageID = "BET FN Posted Price Mgt Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Reduction Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Reduction Date';
        }
        field(4; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(5; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(6; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(10; "Expected Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Reduction Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Expected Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; "Reduction Amount"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Reduction Amount" WHERE("Document No." = FIELD("No.")));
            Caption = 'Reduction Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Expected Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Exp. Inventory Sales Value" WHERE("Document No." = FIELD("No.")));
            Caption = 'Inventory Sales Value';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Inventory Sales Value"; Decimal)
        {

            CalcFormula = Sum("BET FN Posted Price Mgt Dtl Ln"."Inventory Sales Value" WHERE("Document No." = FIELD("No.")));
            Caption = 'Gross Sales Amount before Reduction';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
        }
        field(16; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(17; "Default Reduction %"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Reduction %';
            MaxValue = 100;
            MinValue = 0;
        }
        field(18; "Use Rounded Prices"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Rounded Prices';
        }
        field(19; "Default Customer Price Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Customer Price Group';
            TableRelation = "Customer Price Group";
        }
        field(20; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(21; "From In-Season Controlling"; Boolean)
        {

            Caption = 'From In-Season Controlling';
            DataClassification = CustomerContent;
            Description = 'beterna FD 05.09.18 Kopplung In-Season <> Preisverwaltung';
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
            NoSeriesMgmt_GC.InitSeries(FashionSetup_GT."Posted Retail Price Reductions", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Posting Date" := WorkDate();
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;
}

