/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079285 "BET FN Stock Shlf Prot Hdr"
{
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 7 No. Series

    Caption = 'Stockt. Shelf Protocol Header';
    LookupPageID = "BET FN Stock Shlf Prot Hdr Lt";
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
                    NoSeriesMgmt_GC.TestManual(FashionSetup_GT."Stocktaking Bin Check");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Creation Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date';
        }
        field(4; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location.Code;

            trigger OnValidate()
            var
                StocktakingLinesExistErr: Label 'You can not change the location, because Stoicktaking Lines exist.';
            begin
                StocktakingAreaLines_GT.Reset();
                StocktakingAreaLines_GT.SetRange("Document No.", "No.");
                if not StocktakingAreaLines_GT.IsEmpty() then
                    Error(StocktakingLinesExistErr);
            end;
        }
        field(5; "Journal Batch Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));
        }
        field(6; "Stocktaking with Corrections"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Stocktaking with Corrections';
        }
        field(7; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(11; "Calculated Quantity"; Decimal)
        {

            CalcFormula = Sum("BET FN Stock Shlf Prot Ent".Quantity WHERE("Document No." = FIELD("No.")));
            Caption = 'Calculated Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Journal Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Template".Name WHERE(Type = CONST("Phys. Inventory"));
        }
        field(13; Transferred; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Transferred';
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
        StocktakingLinesExistErr: Label 'You can not delete this Stocktaking, because Stocktaking Lines exist.';
    begin
        StocktakingAreaLines_GT.Reset();
        StocktakingAreaLines_GT.SetRange("Document No.", "No.");
        if not StocktakingAreaLines_GT.IsEmpty() then
            Error(StocktakingLinesExistErr);
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField("Stocktaking Bin Check");
            NoSeriesMgmt_GC.InitSeries(FashionSetup_GT."Stocktaking Bin Check", xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        StocktakingAreaLines_GT: Record "BET FN Stock Shlf Prot Ln";
        StocktakingAreaHeader_GT: Record "BET FN Stock Shlf Prot Hdr";
        FashionSetup_GT: Record "BET FN Fashion Setup";
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;

    procedure AssistEdit(OldDoc_PT: Record "BET FN Stock Shlf Prot Hdr"): Boolean
    begin
        StocktakingAreaHeader_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(FashionSetup_GT."Stocktaking Bin Check");
        if NoSeriesMgmt_GC.SelectSeries(FashionSetup_GT."Stocktaking Bin Check", OldDoc_PT."No. Series",
           StocktakingAreaHeader_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(FashionSetup_GT."Stocktaking Bin Check");
            NoSeriesMgmt_GC.SetSeries(StocktakingAreaHeader_GT."No.");
            Rec := StocktakingAreaHeader_GT;
            exit(true);
        end;

    end;
}

