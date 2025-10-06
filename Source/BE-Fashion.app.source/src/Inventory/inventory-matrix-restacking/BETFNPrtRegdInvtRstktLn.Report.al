/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
report 5407803 "BET FN Prt Regd Invt Rstkt Ln"
{

    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PrintRegInvRestLine.rdlc';

    Caption = 'Print Reg. Inv. Rest. Line';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Brand" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Identification Card" = r,
                      tabledata "BET FN Regd Invt Rstkg Lns" = rm,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Location" = r;

    dataset
    {
        dataitem("Reg. Inv. Restacking Lines"; "BET FN Regd Invt Rstkg Lns")
        {
            DataItemTableView = sorting("Registration No.", "From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);
            RequestFilterFields = "Registration No.", "Registration Date";
            column(ReportName_RegInvRestackingLines; Text003Lbl)
            {
            }
            column(Companyname_RegInvRestackingLines; CompanyName())
            {
            }
            column(Date_RegInvRestackingLines; Format(Today(), 0, 4))
            {
            }
            column(Continued_RegInvRestackingLines; ContinueLbl)
            {
            }
            column(FromLocation_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."From Location")
            {
            }
            column(FromLocationName_RegInvRestackingLines; FromLocation_GT.Name)
            {
            }
            column(ToLocation_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."To Location")
            {
            }
            column(ToLocationName_RegInvRestackingLines; ToLocation_GT.Name)
            {
            }
            column(ItemNo_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Item No.")
            {
            }
            column(ItemDescription_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Item Description")
            {
            }
            column(IdentNo_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Ident No.")
            {
            }
            column(Brand_RegInvRestackingLines; Brand_G)
            {
            }
            column(ItemCategoryCode_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Item Category Code")
            {
            }
            column(Colour_RegInvRestackingLines; StrSubstNo('%1 %2', Colour, "Colour Text"))
            {
            }
            column(UnitPrice_RegInvRestackingLines; UnitPrice_G)
            {
            }
            column(SizeRun_RegInvRestackingLines; "Reg. Inv. Restacking Lines"."Size Run")
            {
            }
            column(Size_RegInvRestackingLines; "Reg. Inv. Restacking Lines".Size)
            {
            }
            column(Quantity_RegInvRestackingLines; "Reg. Inv. Restacking Lines".Quantity)
            {
            }

            trigger OnAfterGetRecord()
            var
                Brand_LT: Record "BET FN Brand";
                IdentCard_LT: Record "BET FN Identification Card";
                RegInvRestackingLine_LT: Record "BET FN Regd Invt Rstkg Lns";
                RestackingLine_LT: Record "BET FN Regd Invt Rstkg Lns";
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

                if LastRegistrationNo_G <> "Registration No." then begin
                    IsGroupChange_G := true;
                    LastRegistrationNo_G := "Registration No.";
                end;

                if IsGroupChange_G then begin
                    FromLocation_GT.Get("From Location");
                    ToLocation_GT.Get("To Location");
                end;

                RegInvRestackingLine_LT.Copy("Reg. Inv. Restacking Lines");

                ItemCatDescription_G := '';
                if ItemCategory_LT.Get("Item Category Code") then
                    ItemCatDescription_G := ItemCategory_LT.Description;

                Brand_G := '';
                if Item_LT.Get("Item No.") then
                    if Brand_LT.Get(Item_LT."BET FN Brand") then
                        Brand_G := Brand_LT.Code;

                if not CurrReport.Preview() then begin
                    RestackingLine_LT.Reset();
                    if RestackingLine_LT.Get("Reg. Inv. Restacking Lines"."Entry No.") then begin
                        RestackingLine_LT."First Printing Date" := Today();
                        RestackingLine_LT."First Printing Time" := Time();
                        RestackingLine_LT.Printed := true;
                        RestackingLine_LT.Modify(true);
                    end;
                end;

                if "Ident No." <> '' then
                    if IdentCard_LT.Get("Ident No.") then
                        UnitPrice_G := IdentCard_LT."Gross Sales Price (LCY)"
                    else
                        if Item_LT.Get("Item No.") then
                            UnitPrice_G := Item_LT."Unit Price"
                        else
                            if Item_LT.Get("Item No.") then
                                UnitPrice_G := Item_LT."Unit Price";

                if Item_GT.Get("Item No.") then;
                if Cloursass_GT.Get("Item No.", Colour) then;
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
        Cloursass_GT: Record "BET FN Colours Assigned";
        Item_GT: Record Item;
        FromLocation_GT: Record Location;
        ToLocation_GT: Record Location;
        IsGroupChange_G: Boolean;
        LastFromLocationCode_G: Code[10];
        LastToLocationCode_G: Code[10];
        LastRegistrationNo_G: Code[20];
        UnitPrice_G: Decimal;
        ContinueLbl: Label 'Continued...';
        Text003Lbl: Label 'Inventory Restacking Sorting List';
        Brand_G: Text[30];
        ItemCatDescription_G: Text[100];

    [Obsolete('#33517 Not in use - will be removed in the future', '24.4')]
    procedure SendAsMail(FromLocation_PT: Code[20]; ToLocation: Code[20])
    begin
    end;

    [Obsolete('#33517 Not in use - will be removed in the future', '24.4')]
    procedure SetPDF(IsPDF_P: Boolean; FromLocation_P: Code[20])
    begin
    end;
}

