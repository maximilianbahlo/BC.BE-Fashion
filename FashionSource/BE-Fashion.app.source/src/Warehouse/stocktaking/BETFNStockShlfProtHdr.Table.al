/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079285 "BET FN Stock Shlf Prot Hdr"
{

    Caption = 'Stockt. Shelf Protocol Header';
    LookupPageId = "BET FN Stock Shlf Prot Hdr Lt";
    DrillDownPageId = "BET FN Stock Shlf Prot Hdr Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Stock Shlf Prot Hdr" = r,
                      tabledata "BET FN Stock Shlf Prot Ln" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    FashionSetup_GT.Get();
                    NoSeries.TestManual(FashionSetup_GT."Stocktaking Bin Check");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Creation Date"; Date)
        {
            Caption = 'Creation Date';
            ToolTip = 'Specifies the Creation Date.';
        }
        field(4; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location.Code;
            ToolTip = 'Specifies the Location Code.';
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
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Batch".Name where("Journal Template Name" = field("Journal Template Name"));
            ToolTip = 'Specifies the Journal Batch Name.';
        }
        field(6; "Stocktaking with Corrections"; Boolean)
        {
            Caption = 'Stocktaking with Corrections';
        }
        field(7; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(11; "Calculated Quantity"; Decimal)
        {

            CalcFormula = sum("BET FN Stock Shlf Prot Ent".Quantity where("Document No." = field("No.")));
            Caption = 'Calculated Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Calculated Quantity.';
        }
        field(12; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
            TableRelation = "Item Journal Template".Name where(Type = const("Phys. Inventory"));
            ToolTip = 'Specifies the Journal Template Name.';
        }
        field(13; Transferred; Boolean)
        {
            Caption = 'Transferred';
            ToolTip = 'Specifies the Transferred.';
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
            if NoSeries.AreRelated(FashionSetup_GT."Stocktaking Bin Check", xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT."Stocktaking Bin Check";
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        StocktakingAreaHeader_GT: Record "BET FN Stock Shlf Prot Hdr";
        StocktakingAreaLines_GT: Record "BET FN Stock Shlf Prot Ln";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(OldDoc_PT: Record "BET FN Stock Shlf Prot Hdr"): Boolean
    begin
        StocktakingAreaHeader_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(FashionSetup_GT."Stocktaking Bin Check");
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT."Stocktaking Bin Check", OldDoc_PT."No. Series",
           StocktakingAreaHeader_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(FashionSetup_GT."Stocktaking Bin Check");
            Rec := StocktakingAreaHeader_GT;
            Rec."No." := NoSeries.GetNextNo(StocktakingAreaHeader_GT."No. Series");
            exit(true);
        end;

    end;
}

