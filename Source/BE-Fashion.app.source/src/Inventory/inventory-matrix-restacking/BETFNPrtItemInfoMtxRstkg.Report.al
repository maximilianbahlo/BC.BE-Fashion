/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
report 5407802 "BET FN Prt Item Info Mtx Rstkg"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PrintItemInfomatrixRestacki.rdlc';

    Caption = 'Print Item Infomatrix Restacking';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Brand" = r,
                      tabledata "BET FN Identification Card" = r,
                      tabledata "BET FN Inventory Rstkg Lns" = rm,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Location" = r;

    dataset
    {
        dataitem("Inventory Restacking Lines"; "BET FN Inventory Rstkg Lns")
        {
            CalcFields = "Colour Text";
            DataItemTableView = sorting("From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);
            column(ReportName_InventoryRestackingLines; Text003Lbl)
            {
            }
            column(Companyname_InventoryRestackingLines; CompanyName())
            {
            }
            column(Date_InventoryRestackingLines; Format(Today(), 0, 4))
            {
            }
            column(Continued_InventoryRestackingLines; ContinueLbl)
            {
            }
            column(FromLocation_InventoryRestackingLines; "Inventory Restacking Lines"."From Location")
            {
            }
            column(FromLocationName_InventoryRestackingLines; FromLocation_GT.Name)
            {
            }
            column(ToLocation_InventoryRestackingLines; "Inventory Restacking Lines"."To Location")
            {
            }
            column(ToLocationName_InventoryRestackingLines; ToLocation_GT.Name)
            {
            }
            column(ItemNo_InventoryRestackingLines; "Inventory Restacking Lines"."Item No.")
            {
            }
            column(ItemDescription_InventoryRestackingLines; "Inventory Restacking Lines"."Item Description")
            {
            }
            column(IdentNo_InventoryRestackingLines; "Inventory Restacking Lines"."Ident No.")
            {
            }
            column(Brand_InventoryRestackingLines; Brand_G)
            {
            }
            column(ItemCategoryCode_InventoryRestackingLines; "Inventory Restacking Lines"."Item Category Code")
            {
            }
            column(Colour_InventoryRestackingLines; StrSubstNo('%1 %2', Colour, "Colour Text"))
            {
            }
            column(UnitPrice_InventoryRestackingLines; UnitPrice_G)
            {
            }
            column(SizeRun_InventoryRestackingLines; "Inventory Restacking Lines"."Size Run")
            {
            }
            column(Size_InventoryRestackingLines; "Inventory Restacking Lines".Size)
            {
            }
            column(Quantity_InventoryRestackingLines; "Inventory Restacking Lines".Quantity)
            {
            }

            trigger OnAfterGetRecord()
            var
                Brand_LT: Record "BET FN Brand";
                IdentCard_LT: Record "BET FN Identification Card";
                InvRestackingLine_LT: Record "BET FN Inventory Rstkg Lns";
                Item_LT: Record Item;
                ItemCategory_LT: Record "Item Category";
            begin
                IsGroupChange_G := false;
                UnitPrice_G := 0;
                if LastFromLocationCode_G <> "From Location" then begin
                    IsGroupChange_G := true;
                    LastFromLocationCode_G := "From Location";
                    if LastToLocationCode_G <> "To Location" then
                        LastToLocationCode_G := "To Location";
                end else
                    if LastToLocationCode_G <> "To Location" then begin
                        IsGroupChange_G := true;
                        LastToLocationCode_G := "To Location";
                    end;

                if IsGroupChange_G then begin
                    FromLocation_GT.Get("From Location");
                    ToLocation_GT.Get("To Location");
                end;

                InvRestackingLine_LT.Copy("Inventory Restacking Lines");

                ItemCatDescription_G := '';
                if ItemCategory_LT.Get("Item Category Code") then
                    ItemCatDescription_G := ItemCategory_LT.Description;

                Brand_G := '';
                if Item_LT.Get("Item No.") then
                    if Brand_LT.Get(Item_LT."BET FN Brand") then
                        Brand_G := Brand_LT.Description;

                if "Ident No." <> '' then
                    if IdentCard_LT.Get("Ident No.") then
                        UnitPrice_G := IdentCard_LT."Gross Sales Price (LCY)"
                    else
                        if Item_LT.Get("Item No.") then
                            UnitPrice_G := Item_LT."Unit Price"
                        else
                            if Item_LT.Get("Item No.") then
                                UnitPrice_G := Item_LT."Unit Price";
            end;

            trigger OnPostDataItem()
            begin
                if not CurrReport.Preview() then begin
                    SetRange("First Printing Date", 0D);
                    ModifyAll("First Printing Date", WorkDate());
                end;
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
    }

    labels
    {
        Page_CaptionLbl = 'Page';
        Of_CaptionLbl = 'of';
        FromStore_CaptionLbl = 'from Store:';
        ToStore_CaptionLbl = 'to Store:';
        ItemNo_CaptionLbl = 'Item No.';
        ItemDesc_CaptionLbl = 'Item#Description';
        IdentNo_CaptionLbl = 'Ident No.';
        Brand_CaptionLbl = 'Brand';
        ItemCategory_CaptionLbl = 'Item#Category';
        Colour_CaptionLbl = 'Colour';
        UnitPrice_CaptionLbl = 'Unit Price';
        SizeRun_CaptionLbl = 'Size#Run';
        Size_CaptionLbl = 'Size';
        Quantity_CaptionLbl = 'Quantity';
        Continued_CaptionLbl = 'Continued';
        Total_CaptionLbl = 'Total';
    }

    var
        FromLocation_GT: Record Location;
        ToLocation_GT: Record Location;
        IsGroupChange_G: Boolean;
        LastFromLocationCode_G: Code[10];
        LastToLocationCode_G: Code[10];
        UnitPrice_G: Decimal;
        ContinueLbl: Label 'Continued...';
        Text003Lbl: Label 'Inventory Restacking Sorting List';
        Brand_G: Text[30];
        ItemCatDescription_G: Text[100];

    [Obsolete('#33517 Not in use - will be removed in the future', '24.4')]
    procedure SendAsMail(FormLocation: Code[20]; ToLocation: Code[20])
    begin
    end;

    [Obsolete('#33517 Not in use - will be removed in the future', '24.4')]
    procedure SetPDF(IsPDF_P: Boolean; FromLocation_P: Code[20])
    begin
    end;
}

