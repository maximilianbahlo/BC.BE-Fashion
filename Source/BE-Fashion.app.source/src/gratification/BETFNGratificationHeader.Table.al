/// <summary>
/// [gratification]
/// Modules: 
/// </summary>
table 5079247 "BET FN Gratification Header"
{
    // BEDAV THK 23.04.14 - komplett überarbeitet
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 18 No. Series

    Caption = 'Gratification Header';
    DataCaptionFields = "No.", Description;
    DrillDownPageID = "BET FN Gratification List";
    LookupPageID = "BET FN Gratification List";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(FashionSetup_GT.Gratifications);
                    "No. Series" := '';
                end;
            end;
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

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No.")));
            Caption = 'No. Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Calculated Grat. Amount (LCY)"; Decimal)
        {

            CalcFormula = sum("BET FN Gratification Dtl Lns"."Gratification Amount (LCY)" where("Document No." = field("No.")));
            Caption = 'Calculated Grat. Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(15; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released,Posted';
            OptionMembers = Open,Released,Posted;
        }
        field(16; "No. with Gratification"; Integer)
        {

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No."),
                                                            "Gratification Amount (LCY)" = filter(<> 0)));
            Caption = 'Nos. wit Gratification';
            Editable = false;
            FieldClass = FlowField;
        }
        field(17; "No. without Gratification"; Integer)
        {

            CalcFormula = count("BET FN Gratification Line" where("Document No." = field("No."),
                                                            "Gratification Amount (LCY)" = filter(= 0)));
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

    trigger OnDelete()
    var
        GratificationDetailLines_LT: Record "BET FN Gratification Dtl Lns";
    begin
        GratificationLine_GT.Reset();
        GratificationLine_GT.SetRange("Document No.", "No.");
        GratificationLine_GT.DeleteAll();

        GratificationDetailLines_LT.Reset();
        GratificationDetailLines_LT.SetRange("Document No.", "No.");
        GratificationDetailLines_LT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Gratifications);
            NoSeriesMgt_GC.InitSeries(FashionSetup_GT.Gratifications, xRec."No. Series", 0D, "No.", "No. Series");
        end;
        "Creation Date" := WorkDate();
        "Created by" := UserId();
    end;

    trigger OnModify()
    begin
        TestField(Status, Status::Open);
    end;

    var
        GratificationHeader_GT: Record "BET FN Gratification Header";
        GratificationLine_GT: Record "BET FN Gratification Line";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(OldBonus_PT: Record "BET FN Gratification Header"): Boolean
    begin
        GratificationHeader_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(Gratifications);
        if NoSeriesMgt_GC.SelectSeries(FashionSetup_GT.Gratifications, OldBonus_PT."No. Series",
           GratificationHeader_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Gratifications);
            NoSeriesMgt_GC.SetSeries(GratificationHeader_GT."No.");
            Rec := GratificationHeader_GT;
            exit(true);
        end;

    end;
}

