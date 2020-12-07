/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
table 5079270 "BET FN Redistribution Document"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 9 No. Series

    Caption = 'Redistribution Document';
    DataCaptionFields = "No.";
    DrillDownPageID = "BET FN Redistribution List";
    LookupPageID = "BET FN Redistribution List";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashSetup_GT.Get();
                    NoSeriesMgt_GC.TestManual(FashSetup_GT.Redistribution);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Redistribution Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Redistribution Date';
        }
        field(3; "No. of Items"; Integer)
        {

            CalcFormula = Count("BET FN Redistribution Item" WHERE("Document No." = FIELD("No.")));
            Caption = 'Nos.of Items';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Used Filters"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Used Filters';
        }
        field(5; "Warehouse redistributed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Warehouse redistributed';
            Editable = false;
        }
        field(6; "Surplus redistributed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Surplus redistributed';
            Editable = false;
        }
        field(7; "Branches redistributed"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Branches redistributed';
            Editable = false;
        }
        field(8; "Surplus fetch back"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Surplus fetch back';
            Editable = false;
        }
        field(9; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(10; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(11; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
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
    begin
        RedistrRank_GT.Reset();
        RedistrRank_GT.SetRange("Document No.", "No.");
        RedistrRank_GT.DeleteAll();
        RedistrItem_GT.Reset();
        RedistrItem_GT.SetRange("Document No.", "No.");
        RedistrItem_GT.DeleteAll();
        RedistrLine_GT.SetRange("Document No.", "No.");
        RedistrLine_GT.DeleteAll();
        Requirement2_GT.SetRange("Document No.", "No.");
        Requirement2_GT.DeleteAll();
        RedistrFromToLocation_GT.SetRange("Document No.", "No.");
        RedistrFromToLocation_GT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            FashSetup_GT.Get();
            FashSetup_GT.TestField("Retail Price Reductions");
            NoSeriesMgt_GC.InitSeries(FashSetup_GT.Redistribution, xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        FashSetup_GT: Record "BET FN Fashion Setup";
        RedistrDoc_GT: Record "BET FN Redistribution Document";
        RedistrFromToLocation_GT: Record "BET FN Redistribution From To";
        RedistrItem_GT: Record "BET FN Redistribution Item";
        RedistrLine_GT: Record "BET FN Redistribution Variant";
        RedistrRank_GT: Record "BET FN Redistribution Ranking";
        Requirement2_GT: Record "BET FN Redistribution Reqt";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(OldRedistrDoc_PT: Record "BET FN Redistribution Document"): Boolean
    begin
        RedistrDoc_GT := Rec;
        FashSetup_GT.Get();
        FashSetup_GT.TestField(FashSetup_GT.Redistribution);
        if NoSeriesMgt_GC.SelectSeries(FashSetup_GT.Redistribution, OldRedistrDoc_PT."No. Series", RedistrDoc_GT."No. Series") then begin
            FashSetup_GT.Get();
            FashSetup_GT.TestField(FashSetup_GT.Redistribution);
            NoSeriesMgt_GC.SetSeries(RedistrDoc_GT."No.");
            Rec := RedistrDoc_GT;
            exit(true);
        end;

    end;
}

