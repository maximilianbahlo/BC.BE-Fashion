/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
report 5407802 "BET FN Prt Item Info Mtx Rstkg"
{
    // beterna CLI 03.11.17 Objekt aus Schortmann-DB übernommen und angepasst

    ApplicationArea = All;
    UsageCategory = Administration;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PrintItemInfomatrixRestacki.rdlc';

    Caption = 'Print Item Infomatrix Restacking';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Inventory Restacking Lines"; "BET FN Inventory Rstkg Lns")
        {
            CalcFields = "Colour Text";
            DataItemTableView = SORTING("From Location", "To Location", "Item Category Code", "Vendor Item No.", "Vendor Item Form", Colour, "Size Run", Size);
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
                InvRestackingLine_LT: Record "BET FN Inventory Rstkg Lns";
                ItemCategory_LT: Record "Item Category";
                Brand_LT: Record "BET FN Brand";
                Item_LT: Record Item;
                IdentCard_LT: Record "BET FN Identification Card";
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
                IsLastRecord_G := InvRestackingLine_LT.Next() = 0;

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
        LastFromLocationCode_G: Code[10];
        LastToLocationCode_G: Code[10];
        IsGroupChange_G: Boolean;
        IsLastRecord_G: Boolean;
        ItemCatDescription_G: Text[30];
        Brand_G: Text[30];
        SendAsMail_G: Boolean;
        FromLocation_G: Code[20];
        UnitPrice_G: Decimal;
        ContinueLbl: Label 'Fortsetzung...';
        Text003Lbl: Label 'Umschichtung Absortierliste';

    [Scope('OnPrem')]
    procedure SendAsMail(FormLocation: Code[20]; ToLocation: Code[20])
    // var
    //     FashionSetup_LT: Record "Fashion Setup";
    //     Mail_LC: Codeunit Mail;
    //     File_Name_L: Text[1024];
    //     SingelFileName_L: Text[1024];
    begin
        /*
        IF SendAsMail_G then begin
          FashionSetup_LT.GET;
          FashionSetup_LT.TestField(FashionSetup_LT."PDF String Print Restacking");
          FashionSetup_LT.TestField(FashionSetup_LT."PDF String Create Restacking");
          FashionSetup_LT.TestField(FashionSetup_LT."PDF Restacking Archive Path");
        
          File_Name_L := StrSubstNo(FashionSetup_LT."PDF String Print Restacking",
                                    {FromLocation_GT.Code,}FromLocation_GT.Code,DELCHR(FORMAT(WORKDATE),'=','.'));
        
          SingelFileName_L :=File_Name_L;
          WHILE StrPos(SingelFileName_L,'\') > 0 DO
            SingelFileName_L := COPYSTR(SingelFileName_L,StrPos(SingelFileName_L,'\')+1);
        
          IF EXISTS(File_Name_L) then begin
            IF Mail_LC.NewMessage(FromLocation_GT."E-Mail",
                                  '',
                                  Text003,
                                  Text004,
                                  File_Name_L,
                                  TRUE) THEN
        
              if not File.Rename(File_Name_L,FashionSetup_LT."PDF Restacking Archive Path" + SingelFileName_L) then begin
                File.Erase(File_Name_L);
              end;
        
          END ELSE
            if not File.Rename(File_Name_L,FashionSetup_LT."PDF Restacking Archive Path" + SingelFileName_L) then begin
              File.Erase(File_Name_L);
            end;
        end;
         */

    end;

    [Scope('OnPrem')]
    procedure SetPDF(IsPDF_P: Boolean; FromLocation_P: Code[20])
    begin
        SendAsMail_G := IsPDF_P;
        FromLocation_G := FromLocation_P;
    end;
}

