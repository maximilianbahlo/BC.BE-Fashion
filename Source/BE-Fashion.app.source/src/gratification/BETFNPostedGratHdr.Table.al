/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079242 "BET FN Posted Grat Hdr"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 18 No. Series

    Caption = 'Posted Gratification Header';
    DataCaptionFields = "No.", Description;
    DrillDownPageID = "BET FN Posted Gratification Lt";
    LookupPageID = "BET FN Posted Gratification Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(2; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(4; "Evaluation Period"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Evaluation Period';
            Editable = false;
        }
        field(5; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(7; "No. Lines"; Integer)
        {

            CalcFormula = Count("BET FN Posted Gratification Ln" WHERE("Document No." = FIELD("No.")));
            Caption = 'No. Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Calculated Grat. Amount (LCY)"; Decimal)
        {

            CalcFormula = Sum("BET FN Gratification Entry"."Gratification Amount (Exp.)" WHERE("Document No." = FIELD("No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; "No. with Gratification"; Integer)
        {

            CalcFormula = Count("BET FN Gratification Line" WHERE("Document No." = FIELD("No."),
                                                            "Gratification Amount (LCY)" = FILTER(<> 0)));
            Caption = 'Nos. wit Gratification';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "No. without Gratification"; Integer)
        {

            CalcFormula = Count("BET FN Gratification Line" WHERE("Document No." = FIELD("No."),
                                                            "Gratification Amount (LCY)" = FILTER(= 0)));
            Caption = 'Nos. without Gratification';
            Editable = false;
            FieldClass = FlowField;
        }
        field(18; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(19; "Create Voucher"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Voucher';
        }
        field(20; "Gratification Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Gratification Type';
            OptionCaption = 'Sales,Date';
            OptionMembers = Umsatz,Datum;
        }
        field(21; "Posting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Posting Date';
        }
        field(22; "Source Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source Document No.';
        }
        field(23; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';
        }
        field(24; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';
        }
        field(25; "Created by"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by';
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
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        if "No." = '' then begin
            FashionSetup_LT.Get();
            FashionSetup_LT.TestField("Posted Gratifications");
            NoSeriesMgt_LC.InitSeries(FashionSetup_LT."Posted Gratifications", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Posting Date" := WorkDate();
    end;
}

