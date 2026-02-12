/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
table 5079350 "BET FN Stocktaking Depr"
{

    Caption = 'Stocktaking Depreciation';
    DataCaptionFields = "No.", Description;
    DrillDownPageId = "BET FN Stocktaking Depr Lt";
    LookupPageId = "BET FN Stocktaking Depr Lt";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Stock Depr Div" = rd,
                      tabledata "BET FN Stock Depr Div Prd" = rd,
                      tabledata "BET FN Stock Depr Item Cat" = rd,
                      tabledata "BET FN Stock Depr Item Cat Prd" = rd,
                      tabledata "BET FN Stocktaking Depr" = rm,
                      tabledata "BET FN Stocktaking Depr Invt" = rd;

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
                    NoSeries.TestManual(FashionSetup_GT.Stocktakings);
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Stocktaking Date"; Date)
        {
            Caption = 'Stocktaking Date';
            ToolTip = 'Specifies the Stocktaking Date.';
            trigger OnValidate()
            begin
                CalcFields("Number of Item Categories");
                TestField("Number of Item Categories", 0);
            end;
        }
        field(3; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Division Filter"; Code[10])
        {
            Caption = 'Division Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Division";
        }
        field(5; "Item Category Filter"; Code[20])
        {
            Caption = 'Item Category Filter';
            FieldClass = FlowFilter;
            TableRelation = "Item Category".Code where("BET FN Division" = field("Division Filter"));
        }
        field(6; "Number of Item Categories"; Integer)
        {
            CalcFormula = count("BET FN Stock Depr Item Cat" where("No." = field("No.")));
            Caption = 'Number of Item Categories';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Number of Item Categories.';
        }
        field(7; Quantity; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt".Quantity where("No." = field("No.")));
            Caption = 'Quantity';
            DecimalPlaces = 0 : 0;
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Quantity.';
        }
        field(8; "Value before Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value before Depreciation" where("No." = field("No.")));
            Caption = 'Value before Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value before Depreciation.';
        }
        field(9; "Value after Depreciation"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Value after Depreciation" where("No." = field("No.")));
            Caption = 'Value after Depreciation';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Value after Depreciation.';
        }
        field(10; "Depreciation Amount"; Decimal)
        {
            CalcFormula = sum("BET FN Stocktaking Depr Invt"."Depreciation Amount" where("No." = field("No.")));
            Caption = 'Depreciation Amount';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(11; Status; Option)
        {
            Caption = 'State';
            Editable = false;
            OptionCaption = 'Open,Prepared,Calculated,Closed';
            OptionMembers = Open,Prepared,Calculated,Closed;
            ToolTip = 'Specifies the Status.';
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
            CalcFormula = count("BET FN Stock Depr Div" where("No." = field("No.")));
            Caption = 'No. of Divisions';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Divisions.';
        }
        field(13; "Comparison Stocktaking"; Code[20])
        {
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
            TableRelation = "BET FN Season";
        }
        field(16; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(17; "Calculation Base"; Option)
        {
            Caption = 'Calculation Base';
            OptionCaption = 'Current Inventory,Inventory at Stocktaking Date,Phys. Inventory Ledger Entry';
            OptionMembers = "Current Inventory","Inventory at Stocktaking Date","Phys. Inventory Ledger Entry";
            ToolTip = 'Specifies the Calculation Base.';
        }
        field(18; "Depreciation Type"; Enum "BET FN Depreciation Type")
        {
            Caption = 'Depreciation Type';
            ToolTip = 'Specifies the Depreciation Type.';
        }
        field(19; "Age Group Filter"; Code[10])
        {
            Caption = 'Age Group Filter';
            FieldClass = FlowFilter;
            TableRelation = "BET FN Stock Depr Age Group";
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
            if NoSeries.AreRelated(FashionSetup_GT.Stocktakings, xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := FashionSetup_GT.Stocktakings;
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        StocktakingInvPostingGroup_GT: Record "BET FN Stock Depr Div";
        "Stocktaking%InvPost/Season_GT": Record "BET FN Stock Depr Div Prd";
        StocktakingItemCategory_GT: Record "BET FN Stock Depr Item Cat";
        "Stocktaking%ItemCat/Season_GT": Record "BET FN Stock Depr Item Cat Prd";
        StocktakingAmortise_GT: Record "BET FN Stocktaking Depr";
        StocktakingInventory_GT: Record "BET FN Stocktaking Depr Invt";
        NoSeries: Codeunit "No. Series";

    procedure AssistEdit(OldStockTaking_PT: Record "BET FN Stocktaking Depr"): Boolean
    begin
        StocktakingAmortise_GT := Rec;
        FashionSetup_GT.Get();
        FashionSetup_GT.TestField(Stocktakings);
        if NoSeries.LookupRelatedNoSeries(FashionSetup_GT.Stocktakings, OldStockTaking_PT."No. Series",
           StocktakingAmortise_GT."No. Series")
        then begin
            FashionSetup_GT.Get();
            FashionSetup_GT.TestField(Stocktakings);
            Rec := StocktakingAmortise_GT;
            Rec."No." := NoSeries.GetNextNo(StocktakingAmortise_GT."No. Series");
            exit(true);
        end;

    end;

    procedure CloseDoc(var StockDepr_PT: Record "BET FN Stocktaking Depr")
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

