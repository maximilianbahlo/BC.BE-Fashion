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
    DrillDownPageId = "BET FN Posted Gratification Lt";
    LookupPageId = "BET FN Posted Gratification Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
        }
        field(2; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(4; "Evaluation Period"; Text[250])
        {
            Caption = 'Evaluation Period';
            Editable = false;
            ToolTip = 'Specifies the Evaluation Period.';
        }
        field(5; Description; Text[50])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(7; "No. Lines"; Integer)
        {

            CalcFormula = count("BET FN Posted Gratification Ln" where("Document No." = field("No.")));
            Caption = 'No. Lines';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. Lines.';
        }
        field(8; "Calculated Grat. Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Gratification Entry"."Gratification Amount (Exp.)" where("Document No." = field("No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Calculated Grat. Amount (LCY).';
        }
        field(16; "No. with Gratification"; Integer)
        {

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No."),
                                                            "Gratification Amount (LCY)" = filter(<> 0)));
            Caption = 'Nos. wit Gratification';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. with Gratification.';
        }
        field(17; "No. without Gratification"; Integer)
        {

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No."),
                                                            "Gratification Amount (LCY)" = filter(= 0)));
            Caption = 'Nos. without Gratification';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the No. without Gratification.';
        }
        field(18; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(19; "Create Voucher"; Boolean)
        {
            Caption = 'Create Voucher';
            ToolTip = 'Specifies if a voucher should be created.';
        }
        field(20; "Gratification Type"; Option)
        {
            Caption = 'Gratification Type';
            OptionCaption = 'Sales,Date';
            OptionMembers = Umsatz,Datum;
            ToolTip = 'Specifies the Gratification Type.';
        }
        field(21; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            ToolTip = 'Specifies the Posting Date.';
        }
        field(22; "Source Document No."; Code[20])
        {
            Caption = 'Source Document No.';
        }
        field(23; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the Starting Date.';
        }
        field(24; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the Ending Date.';
        }
        field(25; "Created by"; Code[50])
        {
            Caption = 'Created by';
            ToolTip = 'Specifies the Created by.';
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
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            FashionSetup_LT.Get();
            if FashionSetup_LT."Posted Gratifications" = '' then
                BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Posted Gratifications"));
            if NoSeries.AreRelated(FashionSetup_LT."Posted Gratifications", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_LT."Posted Gratifications";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        "Posting Date" := WorkDate();
    end;
}

