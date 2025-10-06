/// <summary>
/// [price-management]
/// Modules: 
/// </summary>
report 5079252 "BET FN Gross Sales Price Mods"
{

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/GrossSalesPriceMod.rdlc';

    Caption = 'Gross Sales Price Modifications';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Price Mgt Detail Line" = r,
                      tabledata "BET FN Price Mgt Header" = r;

    dataset
    {
        dataitem("Price Management"; "BET FN Price Mgt Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", Status;
            column(No_PriceManagement; "No.")
            {
            }
            column(ReductionDate_PriceManagement; Format("Reduction Date", 0, 7))
            {
            }
            column(DefaultCustomerPriceGroup_PriceManagement; "Customer Price Group")
            {
            }
            dataitem("Price Management Detail Line"; "BET FN Price Mgt Detail Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Item No.", "Colour Code");
                column(LineNo_PriceManagementDetailLine; "Line No.")
                {
                }
                column(EntryNo_PriceManagementDetailLine; "Entry No.")
                {
                }
                column(ItemNo_PriceManagementDetailLine; "Item No.")
                {
                }
                column(SizeRun_PriceManagementDetailLine; "Size Run")
                {
                }
                column(SizeCode_PriceManagementDetailLine; "Size Code")
                {
                }
                column(ColourCode_PriceManagementDetailLine; Colour_G)
                {
                }
                column(CurrGrossSalesPriceLCY_PriceManagementDetailLine; "Curr. Gross Sales Price (LCY)")
                {
                }
                column(NewGrossSalesPriceLCY_PriceManagementDetailLine; "New Gross Sales Price (LCY)")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    SetAggregationLevel("Price Management Detail Line");
                    Colour_G := "Colour Code";

                    // Überspringen von gleichen Zeilen
                    // Sortierung beachten !
                    case AggregationLevel_G of
                        AggregationLevel_G::Item:
                            begin
                                SetRange("Item No.", "Item No.");
                                FindLast();
                                SetRange("Item No.");

                                "Size Run" := '';
                                "Size Code" := '';
                                Colour_G := '';
                            end;
                        AggregationLevel_G::Colour:
                            begin
                                SetRange("Item No.", "Item No.");
                                SetRange("Colour Code", "Colour Code");
                                FindLast();
                                SetRange("Item No.");
                                SetRange("Colour Code");

                                "Size Run" := '';
                                "Size Code" := '';
                            end;
                    end;
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        DocumentCaption = 'Gross Sales Price Modifications';
        PageCaption = 'Page';
        ItemNoCaption = 'Item';
        ColourCaption = 'Colour';
        SizeCaption = 'Colour';
        OldPriceCaption = 'Old Price';
        NewPriceCaption = 'New Price';
        PriceGroupCaption = 'Customer Price Group';
        DateCaption = 'Date';
    }

    var
        AggregationLevel_G: Option Variant,Colour,Item;
        Colour_G: Text[50];

    local procedure SetAggregationLevel(PriceManagementDetailLine_PT: Record "BET FN Price Mgt Detail Line")
    var
        PriceManagementDetailLine_LT: Record "BET FN Price Mgt Detail Line";
        Continue_L: Boolean;
    begin
        PriceManagementDetailLine_LT.SetCurrentKey("Document No.", "Item No.", "Colour Code");
        PriceManagementDetailLine_LT.SetRange("Document No.", PriceManagementDetailLine_PT."Document No.");
        PriceManagementDetailLine_LT.SetRange("Item No.", PriceManagementDetailLine_PT."Item No.");
        Continue_L := PriceManagementDetailLine_LT.FindSet();
        while (PriceManagementDetailLine_LT."Curr. Gross Sales Price (LCY)" = PriceManagementDetailLine_PT."Curr. Gross Sales Price (LCY)")
          and (PriceManagementDetailLine_LT."New Gross Sales Price (LCY)" = PriceManagementDetailLine_PT."New Gross Sales Price (LCY)")
          and Continue_L
        do
            Continue_L := PriceManagementDetailLine_LT.Next() <> 0;

        if not Continue_L then begin
            AggregationLevel_G := AggregationLevel_G::Item;
            exit;
        end;

        PriceManagementDetailLine_LT.SetRange("Colour Code", PriceManagementDetailLine_PT."Colour Code");
        Continue_L := PriceManagementDetailLine_LT.FindSet();
        while (PriceManagementDetailLine_LT."Curr. Gross Sales Price (LCY)" = PriceManagementDetailLine_PT."Curr. Gross Sales Price (LCY)")
          and (PriceManagementDetailLine_LT."New Gross Sales Price (LCY)" = PriceManagementDetailLine_PT."New Gross Sales Price (LCY)")
          and Continue_L
        do
            Continue_L := PriceManagementDetailLine_LT.Next() <> 0;

        if not Continue_L then begin
            AggregationLevel_G := AggregationLevel_G::Colour;
            exit;
        end;

        AggregationLevel_G := AggregationLevel_G::Variant;

    end;
}

