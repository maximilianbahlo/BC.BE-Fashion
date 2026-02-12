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
                    tabledata "BET FN Price Mgt Header" = r,
                    tabledata "BET FN Colours Assigned" = r,
                    tabledata Item = r,
                    tabledata "BET FN Vendor Colours Assigned" = r,
                    tabledata "BET FN Price Mgt Line" = r;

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
            column(PrintVendorItemNo; PrintVendorItemNoBool)
            {
            }
            column(PrintVendorColour; PrintVendorColourBool)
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
                column(VendorItemNo; "Vendor Item No. 50") { }
                column(VendorColourText; GetVendorColour()) { }
                column(Brand; GetBrand()) { }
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
            area(Content)
            {
                group(Group)
                {
                    Caption = 'Options';
                    field(PrintVendorItemNo; PrintVendorItemNoBool)
                    {
                        Caption = 'Print Vendor Item No.';
                        ToolTip = 'Specifies whether to print the vendor item number or the internal item number.';
                        ApplicationArea = All;
                    }
                    field(PrintVendorColour; PrintVendorColourBool)
                    {
                        Caption = 'Print Vendor Colour';
                        ToolTip = 'Specifies the value of the Print Vendor Colour field.';
                        ApplicationArea = All;
                    }
                }
            }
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
        SizeCaption = 'Size';
        OldPriceCaption = 'Old Price';
        NewPriceCaption = 'New Price';
        PriceGroupCaption = 'Customer Price Group';
        DateCaption = 'Date';
        VendorItemNoCaption = 'Vendor Item No.';
        VendorColourCaption = 'Vendor Colour';
        BrandCaption = 'Brand';
    }

    var
        AggregationLevel_G: Option Variant,Colour,Item;
        Colour_G: Text[50];
        PrintVendorItemNoBool: Boolean;
        PrintVendorColourBool: Boolean;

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

    local procedure GetVendorColour(): Text
    var
        Item: Record Item;
        VendorColoursAssigned: Record "BET FN Vendor Colours Assigned";
        ColoursAssigned: Record "BET FN Colours Assigned";
    begin
        if not Item.Get("Price Management Detail Line"."Item No.") then
            exit('');
        if PrintVendorColourBool then begin
            VendorColoursAssigned.Reset();
            VendorColoursAssigned.SetRange("Item No.", "Price Management Detail Line"."Item No.");
            VendorColoursAssigned.SetRange("Colour Code", "Price Management Detail Line"."Colour Code");
            VendorColoursAssigned.SetRange("Vendor No.", "Price Management Detail Line"."Vendor No.");
            if VendorColoursAssigned.FindFirst() then
                exit(VendorColoursAssigned."Vendor Colour Code" + ' ' + VendorColoursAssigned."Vendor Colour Description")
            else
                exit('');
        end else begin
            ColoursAssigned.Reset();
            ColoursAssigned.SetRange("Item No.", "Price Management Detail Line"."Item No.");
            ColoursAssigned.SetRange("Colour Code", "Price Management Detail Line"."Colour Code");
            if ColoursAssigned.FindFirst() then
                exit(ColoursAssigned."Colour Code" + ' ' + ColoursAssigned."Colour Description")
            else
                exit('');
        end;
    end;

    local procedure GetBrand(): Code[10]
    var
        PriceMgtLine: Record "BET FN Price Mgt Line";
    begin
        if not PriceMgtLine.Get("Price Management Detail Line"."Document No.", "Price Management Detail Line"."Line No.") then
            exit('');

        exit(PriceMgtLine.Brand);
    end;
}

