/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079350 "BET FN Stocktaking Depr Lt"
{
    AccessByPermission = tabledata "BET FN Stocktaking Depr" = R;
    ApplicationArea = All;
    Caption = 'Stocktaking Depreciation List';
    CardPageId = "BET FN Stocktaking Depr Crd";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "BET FN Stocktaking Depr";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Calculation Base"; Rec."Calculation Base")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. of Divisions"; Rec."No. of Divisions")
                {
                }
                field("Number of Item Categories"; Rec."Number of Item Categories")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

