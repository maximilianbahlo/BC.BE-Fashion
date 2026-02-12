/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
report 5407804 "BET FN Transfer Allocation"
{

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/TransferAllocation.rdlc';

    Caption = 'Transfer Allocation';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "Item" = r,
                      tabledata "Location" = r,
                      tabledata "BET FN Replenishment Header" = r,
                      tabledata "BET FN Replenishment Line" = r;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number);
            MaxIteration = 1;
            column(Companyname_Integer; CompanyName())
            {
            }
            column(ReportName_G; TransferAllocLbl)
            {
            }
        }
        dataitem("Replenishment Header"; "BET FN Replenishment Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            column(No_ReplenishmentHeader; "Replenishment Header"."No.")
            {
            }
            dataitem("Replenishment Line"; "BET FN Replenishment Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");
                column(ReplenishmentfromLocation_ReplenishmentLine; "Replenishment Line"."Replenishment from Location")
                {
                }
                column(ReplenishmentfromLocationName_ReplenishmentLine; FromLocation_GT.Name)
                {
                }
                column(LocationCode_ReplenishmentLine; "Replenishment Line"."Location Code")
                {
                }
                column(LocationCodeName_ReplenishmentLine; ToLocation_GT.Name)
                {
                }
                column(ItemCategoryCode_Item; Item_GT."Item Category Code")
                {
                }
                column(ItemNo_ReplenishmentLine; "Replenishment Line"."Item No.")
                {
                }
                column(ItemDescription_ReplenishmentLine; "Replenishment Line"."Item Description")
                {
                }
                column(Colour_ReplenishmentLine; "Replenishment Line".Colour)
                {
                }
                column(SizeRun_ReplenishmentLine; "Replenishment Line"."Size Run")
                {
                }
                column(Size_ReplenishmentLine; "Replenishment Line".Size)
                {
                }
                column(Quantity_ReplenishmentLine; "Replenishment Line".Quantity)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    FromLocation_GT.Get("Replenishment from Location");
                    ToLocation_GT.Get("Location Code");
                    Item_GT.Get("Item No.");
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
        Page_CaptionLbl = 'Page';
        Of_CaptionLbl = 'of';
        LocationCode_CaptionLbl = 'Location';
        ReplenishmentLocation_CaptionLbl = 'Replenishment Location';
        DocumentNo_CaptionLbl = 'Doc. No.';
        ItemCategory_CaptionLbl = 'Item Cat.';
        ItemNo_CaptionLbl = 'Item No.';
        Description_CaptionLbl = 'Description';
        Colour_CaptionLbl = 'Colour';
        SizeRun_CaptionLbl = 'Size Run';
        Size_CaptionLbl = 'Size';
        QtyToReplenish_CaptionLbl = 'Qty. to#replenish';
        Total_CaptionLbl = 'Total';
    }

    var
        Item_GT: Record Item;
        FromLocation_GT: Record Location;
        ToLocation_GT: Record Location;
        TransferAllocLbl: Label 'Transfer Allocation';
}

