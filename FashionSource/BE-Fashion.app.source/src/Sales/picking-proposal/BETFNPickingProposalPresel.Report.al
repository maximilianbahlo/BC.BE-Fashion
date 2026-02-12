/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
report 5232714 "BET FN Picking Proposal Presel"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Picking Proposal Preselection';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Picking Proposal Header" = r,
                    tabledata "BET FN Picking Prpsl Pres Fltr" = r;

    dataset
    {
        dataitem("Picking Proposal Pres. Filter"; "BET FN Picking Prpsl Pres Fltr")
        {
            DataItemTableView = sorting("Picking Proposal No.");
            RequestFilterFields = "Shipment Date", "Order Season", "Item No.", "Item No. 2", Colour, "Size Run", Size, "Location Code", "Sales Document No.", "Sell-to Customer No.",
                                  "Customer Group", "Ship-to Country/Region Code", "Shipping Agent Code", "Order Type (variable)", "Currency Code", "Final Customer No.",
                                  "Final Sales Order No.";

            trigger OnPreDataItem()
            begin
                CurrReport.Break();
            end;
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

        trigger OnOpenPage()
        begin
            "Picking Proposal Pres. Filter".SetFilter("Shipment Date", '..%1', WorkDate());
        end;
    }

    labels
    {
    }

    trigger OnPostReport()
    var
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        Clear(PickingProposalMgt_LC);
        OrdersWithItemNo_G := '';
        OrdersWithItemNo2_G := '';
        OrdersItemCat_G := '';
        PickingProposalMgt_LC.Preselection(
          "Picking Proposal Pres. Filter", PickingProposalHeader_GT, false, OrdersWithItemNo_G, OrdersWithItemNo2_G, OrdersItemCat_G);
    end;

    var
        PickingProposalHeader_GT: Record "BET FN Picking Proposal Header";
        OrdersItemCat_G: Code[200];
        OrdersWithItemNo2_G: Code[200];
        OrdersWithItemNo_G: Code[200];

    procedure SetPickPropHeader(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    begin
        PickingProposalHeader_GT := PickingProposalHeader_PT;
    end;
}

