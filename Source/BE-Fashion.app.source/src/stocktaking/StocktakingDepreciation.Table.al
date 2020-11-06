/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
table 5079350 "Stocktaking Depreciation"
{
    // beterna USC 01.03.2018 - #1074 Code10 => Code20 bei Item Category Code
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 16 No. Series

    Caption = 'Stocktaking  Depreciation';
    DataCaptionFields = "No.", Description;
    DrillDownPageID = "Stocktaking Depreciation List";
    LookupPageID = "Stocktaking Depreciation List";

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
                    NoSeriesMgmt_GC.TestManual(FashionSetup_GT.Stocktakings);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Stocktaking Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Stocktaking Date';

            trigger OnValidate()
            begin
                CalcFields("Number of Item Categories");
                TestField("Number of Item Categories", 0);
            end;
        }
        field(3; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Division Filter"; Code[10])
        {

            Caption = 'Division Filter';
            FieldClass = FlowFilter;
            TableRelation = Division;
        }
        field(5; "Item Category Filter"; Code[20])
        {

            Caption = 'Item Category Filter';
            Description = 'beterna USC 01.03.18 Code10 => Code20';
            FieldClass = FlowFilter;
            TableRelation = "Item Category".Code WHERE(Division = FIELD("Division Filter"));
        }
        field(6; "Number of Item Categories"; Integer)
        {

            CalcFormula = Count ("Stockt. Depr. Item Category" WHERE("No." = FIELD("No.")));
            Caption = 'Number of Item Categories';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; Quantity; Decimal)
        {

            CalcFormula = Sum ("Stockt. Depr. Inventory".Quantity WHERE("No." = FIELD("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Value before Depreciation"; Decimal)
        {

            CalcFormula = Sum ("Stockt. Depr. Inventory"."Value before Depreciation" WHERE("No." = FIELD("No.")));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Value after Depreciation"; Decimal)
        {

            CalcFormula = Sum ("Stockt. Depr. Inventory"."Value after Depreciation" WHERE("No." = FIELD("No.")));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Depreciation Amount"; Decimal)
        {

            CalcFormula = Sum ("Stockt. Depr. Inventory"."Depreciation Amount" WHERE("No." = FIELD("No.")));
            Caption = 'Depreciation Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(11; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'State';
            Editable = false;
            OptionCaption = 'Open,Prepared,Calculated,Closed';
            OptionMembers = Open,Prepared,Calculated,Closed;

            trigger OnValidate()
            var
                StatusCannotBeModifiedErr: Label 'Status cannot be modified from %1 to %2.', Comment = '%1, %2';
            begin
                if Status < xRec.Status then
                    Error(StatusCannotBeModifiedErr, xRec.Status, Status);
            end;
        }
        field(12; "No. of Divisions"; Integer)
        {

            CalcFormula = Count ("Stockt. Depr. Division" WHERE("No." = FIELD("No.")));
            Caption = 'No. of Divisions';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Comparison Stocktaking';
            TableRelation = "Item Category";

            trigger OnValidate()
            begin
                if "Comparison Stocktaking" <> '' then begin
                    StocktakingAmortise_GT.Get("Comparison Stocktaking");
                    StocktakingAmortise_GT.TestField(Status, StocktakingAmortise_GT.Status::Prepared);
                end;
            end;
        }
        field(15; "Season Filter"; Code[10])
        {

            Caption = 'Season Filter';
            FieldClass = FlowFilter;
            TableRelation = Season;
        }
        field(16; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna CLI 15.08.19 #1334 Code10 > Code20';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(17; "Calculation Base"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Base';
            OptionCaption = 'Current Inventory,Inventory at Stocktaking Date,Phys. Inventory Ledger Entry';
            OptionMembers = "Current Inventory","Inventory at Stocktaking Date","Phys. Inventory Ledger Entry";
        }
        field(18; "Depreciation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Depreciation Type';
            OptionCaption = 'Season,Age Group';
            OptionMembers = Season,"Age Group";
        }
        field(19; "Age Group Filter"; Code[10])
        {

            Caption = 'Age Group Filter';
            FieldClass = FlowFilter;
            TableRelation = "Stockt. Depr. Age Group";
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
        StocktakingItemCategory_GT.SetRange("No.", "No.");
        StocktakingItemCategory_GT.DeleteAll();

        StocktakingInvPostingGroup_GT.SetRange("No.", "No.");
        StocktakingInvPostingGroup_GT.DeleteAll();

        "Stocktaking%InvPost/Season_GT".SetRange("No.", "No.");
        "Stocktaking%InvPost/Season_GT".DeleteAll();

        "Stocktaking%ItemCat/Season_GT".SetRange("No.", "No.");
        "Stocktaking%ItemCat/Season_GT".DeleteAll();

        StocktakingInventory_GT.SetRange("No.", "No.");
        StocktakingInventory_GT.DeleteAll();
    end;

    trigger OnInsert()
    begin
        FashionSetup_GT.Get();
        if "No." = '' then begin
            FashionSetup_GT.TestField(Stocktakings);
            NoSeriesMgmt_GC.InitSeries(FashionSetup_GT.Stocktakings, xRec."No. Series", 0D, "No.", "No. Series");
        end;
    end;

    var
        FashionSetup_GT: Record "Fashion Setup";
        "Stocktaking%InvPost/Season_GT": Record "Stockt. Depr.% Division/Period";
        "Stocktaking%ItemCat/Season_GT": Record "Stockt. Depr.% Item C./Period";
        StocktakingAmortise_GT: Record "Stocktaking Depreciation";
        StocktakingInventory_GT: Record "Stockt. Depr. Inventory";
        StocktakingInvPostingGroup_GT: Record "Stockt. Depr. Division";
        StocktakingItemCategory_GT: Record "Stockt. Depr. Item Category";
        NoSeriesMgmt_GC: Codeunit NoSeriesManagement;
        
    [Scope('OnPrem')]
    procedure AssistEdit(OldStockTaking_PT: Record "Stocktaking Depreciation"): Boolean
    begin
        StocktakingAmortise_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(Stocktakings);
        if NoSeriesMgmt_GC.SelectSeries(FashionSetup_GT.Stocktakings, OldStockTaking_PT."No. Series",
           StocktakingAmortise_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Stocktakings);
            NoSeriesMgmt_GC.SetSeries(StocktakingAmortise_GT."No.");
            Rec := StocktakingAmortise_GT;
            exit(true);
        end;

    end;

    [Scope('OnPrem')]
    procedure CloseDoc(var StockDepr_PT: Record "Stocktaking Depreciation")
    var
        StatusNotCalculatedErr: Label 'To close document, status have to be "Calculated".';
    begin
        if StockDepr_PT.Status = StockDepr_PT.Status::Closed then
            exit;
        if StockDepr_PT.Status <> StockDepr_PT.Status::Calculated then
            Error(StatusNotCalculatedErr);
        StockDepr_PT.Status := StockDepr_PT.Status::Closed;
        StockDepr_PT.Modify();
    end;
}

