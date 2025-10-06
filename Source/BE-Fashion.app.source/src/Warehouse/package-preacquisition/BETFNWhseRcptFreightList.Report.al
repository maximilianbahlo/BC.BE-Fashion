/// <summary>
/// Report BET FN Whse Rcpt Freight List (ID 5581062).
/// </summary>
report 5581062 "BET FN Whse Rcpt Freight List"
{
    ApplicationArea = Warehouse;
    UsageCategory = Documents;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/WhseRcptFreightListFN.rdlc';
    Caption = 'Whse. Receipt Freight List';
    Extensible = true;
    Permissions = tabledata "BET FN Sizes Assigned" = r,
                      tabledata "BET FN Whse. Rcpt. Freight H." = r,
                      tabledata "BET FN Whse. Rcpt. Freight L." = r,
                      tabledata "BET FN Whse. Receipt P. Header" = r,
                      tabledata "BET FN Whse. Receipt P. Line" = r,
                      tabledata "Company Information" = r,
                      tabledata "Item" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Sales & Receivables Setup" = r,
                      tabledata "Tenant Media" = r,
                      tabledata "Vendor" = r;

    dataset
    {
        dataitem("BET FN Whse. Rcpt. Freight H."; "BET FN Whse. Rcpt. Freight H.")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            column(FreightListNo; "No.")
            {
            }
            dataitem(SendHeaderFields; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));
                column(ShipToAddr1; BuyfromAddr[1])
                {
                }
                column(ShipToAddr2; BuyfromAddr[2])
                {
                }
                column(ShipToAddr3; BuyfromAddr[3])
                {
                }
                column(ShipToAddr4; BuyfromAddr[4])
                {
                }
                column(ShipToAddr5; BuyfromAddr[5])
                {
                }
                column(ShipToAddr6; BuyfromAddr[6])
                {
                }
                column(ShipToAddr7; BuyfromAddr[7])
                {
                }
                column(ShipToAddr8; BuyfromAddr[8])
                {
                }
                column(CompAddr1; CompAddr[1])
                {
                }
                column(CompAddr2; CompAddr[2])
                {
                }
                column(CompAddr3; CompAddr[3])
                {
                }
                column(CompAddr4; CompAddr[4])
                {
                }
                column(CompAddr5; CompAddr[5])
                {
                }
                column(CompAddr6; CompAddr[6])
                {
                }
                column(CompAddr7; CompAddr[7])
                {
                }
                column(CompAddr8; CompAddr[8])
                {
                }

                column(WhseRcptFreightListCaption; WhseRcptFreightListLbl)
                {
                }
                column(WhseRcptFreightListNoCaption; WhseRcptFreightListNoLbl)
                {
                }

                column(PhoneNo_CompanyInformationCaption; PhoneNoLbl)
                {
                }
                column(PhoneNo_CompanyInformation; CompanyInformation."Phone No.")
                {
                }
                column(FaxNo_CompanyInformationCaption; FaxNoLbl)
                {
                }
                column(FaxNo_CompanyInformation; CompanyInformation."Fax No.")
                {
                }
                column(HomePage_CompanyInformationCaption; HomepageLbl)
                {
                }
#pragma warning disable AL0432
                column(HomePage_CompanyInformation; CompanyInformation."Home Page")
#pragma warning restore AL0432
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#33536 Resolve warnings. Will be removed, because of obsolete field "Home Page".';
                    ObsoleteTag = '24.4';
                }
                column(EMail_CompanyInformationCaption; EmailLbl)
                {
                }
                column(EMail_CompanyInformation; CompanyInformation."E-Mail")
                {
                }
                column(Picture_CompanyInformation; CompanyInformation.Picture)
                {
                }
                column(LogoPositiononDocuments_SalesSetup; Format(SalesReceivablesSetup."Logo Position on Documents", 0, 2))
                {
                }

                column(Footer_1_1; FooterArray[1] [1])
                {
                }
                column(Footer_1_2; FooterArray[1] [2])
                {
                }
                column(Footer_1_3; FooterArray[1] [3])
                {
                }
                column(Footer_1_4; FooterArray[1] [4])
                {
                }
                column(Footer_2_1; FooterArray[2] [1])
                {
                }
                column(Footer_2_2; FooterArray[2] [2])
                {
                }
                column(Footer_2_3; FooterArray[2] [3])
                {
                }
                column(Footer_2_4; FooterArray[2] [4])
                {
                }
                column(Footer_3_1; FooterArray[3] [1])
                {
                }
                column(Footer_3_2; FooterArray[3] [2])
                {
                }
                column(Footer_3_3; FooterArray[3] [3])
                {
                }
                column(Footer_3_4; FooterArray[3] [4])
                {
                }
                column(Footer_4_1; FooterArray[4] [1])
                {
                }
                column(Footer_4_2; FooterArray[4] [2])
                {
                }
                column(Footer_4_3; FooterArray[4] [3])
                {
                }
                column(Footer_4_4; FooterArray[4] [4])
                {
                }

                column(WhseRcptPackageNoCaption; WhseRcptPackageNoLbl)
                {
                }
                column(ItemNoCaption; ItemNoLbl)
                {
                }
                column(DescriptionCaption; DescriptionLbl)
                {
                }
                column(ColourCaption; ColourLbl)
                {
                }
                column(SizeRunCaption; SrLbl)
                {
                }
                column(SizeCaption; SizeLbl)
                {
                }
                column(QtyCaption; QuantityLbl)
                {
                }
                column(UOMCaption; UomLbl)
                {
                }
                column(TotalQty; TotalQty)
                {
                }
            }
            dataitem("BET FN Whse. Rcpt. Freight L."; "BET FN Whse. Rcpt. Freight L.")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "BET FN Whse. Rcpt. Freight H.";
                DataItemTableView = sorting("Document No.", "Line No.");

                column(Line_No_; "Line No.")
                {
                }
                column(Whse__Rcpt__Package_No_; "Whse. Rcpt. Package No.")
                {
                }
                column(PackageQty; Quantity)
                {
                }

                dataitem("BET FN Whse. Receipt P. Line"; "BET FN Whse. Receipt P. Line")
                {
                    DataItemLinkReference = "BET FN Whse. Rcpt. Freight L.";
                    DataItemLink = "Document No." = field("Whse. Rcpt. Package No.");
                    DataItemTableView = sorting("Document No.", "Line No.");

                    column(PackageLine_No_; "Line No.")
                    {
                    }

                    column(ItemNo; ItemNo)
                    {
                    }

                    column(Description; ItemDescription)
                    {
                    }

                    column(Colour; Colour)
                    {
                    }

                    column(SizeRun; "Size Run")
                    {
                    }

                    column(Size; Size)
                    {
                    }

                    column(Qty; Quantity)
                    {
                    }

                    column(UOM; "Unit of Measure Code")
                    {
                    }

                    trigger OnAfterGetRecord()
                    var
                        SizesAssigned: Record "BET FN Sizes Assigned";
                        Item: Record Item;
                    begin
                        Item.Get("Item No.");
                        ItemDescription := Item.Description;

                        if SizesAssigned.Get("Size Run", Size) then
                            if SizesAssigned."Print Size" <> '' then
                                Size := SizesAssigned."Print Size";

                        ItemNo := FashionLayoutMgt.GetItemNo("BET FN Whse. Receipt P. Line"."Item No.");
                    end;
                }
            }

            trigger OnAfterGetRecord()
            begin
                CalcTotals("BET FN Whse. Rcpt. Freight H.");
                FormatAddressFields("BET FN Whse. Rcpt. Freight H."."Vendor No.");
                FormatDocumentFields();
            end;
        }
    }

    trigger OnInitReport()
    begin
        SalesReceivablesSetup.Get();
        CompanyInformation.Get();

        PrintLogo := SalesReceivablesSetup."Logo Position on Documents" <> SalesReceivablesSetup."Logo Position on Documents"::"No Logo";
    end;

    trigger OnPreReport()
    begin
        if PrintLogo then
            CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        FashionLayoutMgt: Codeunit "BET FN Fashion Layout Mgt";
        FormatAddress: Codeunit "Format Address";
        PrintLogo: Boolean;
        ItemNo: Code[20];
        TotalQty: Decimal;
        ColourLbl: Label 'Colour';
        DescriptionLbl: Label 'Description';
        EmailLbl: Label 'E-Mail';
        FaxNoLbl: Label 'Fax No.';
        HomepageLbl: Label 'Homepage';
        ItemNoLbl: Label 'Item No.';
        PhoneNoLbl: Label 'Phone No.';
        QuantityLbl: Label 'Quantity';
        SizeLbl: Label 'Size';
        SrLbl: Label 'Size Run';
        UomLbl: Label 'Unit of Measure';
        WhseRcptFreightListLbl: Label 'Warehouse Receipt Freight List';
        WhseRcptFreightListNoLbl: Label 'Whse. Reciept Freight List No.';
        WhseRcptPackageNoLbl: Label 'Whse. Receipt Package No.';
        BuyfromAddr: array[8] of Text[50];
        CompAddr: array[8] of Text[50];
        FooterArray: array[4, 4] of Text[50];
        ItemDescription: Text[100];

    local procedure FormatAddressFields(VendorNo: Code[20])
    var
        Vendor: Record Vendor;
    begin
        Vendor.Get(VendorNo);
        FormatAddress.Vendor(BuyfromAddr, Vendor);
        FormatAddress.Company(CompAddr, CompanyInformation);
    end;

    local procedure FormatDocumentFields()
    var
        PurchaseHeader: Record "Purchase Header";
        TempTenantMedia: Record "Tenant Media" temporary;
    begin
        FashionLayoutMgt.GetFooterAsArrayOrPictureFromPurchHeader(Report::"BET FN Whse Rcpt Freight List", PurchaseHeader, FooterArray, TempTenantMedia);
    end;

    local procedure CalcTotals(BETFNWhseRcptFreightH: Record "BET FN Whse. Rcpt. Freight H.")
    var
        BETFNWhseRcptFreightL: Record "BET FN Whse. Rcpt. Freight L.";
        BETFNWhseReceiptPHeader: Record "BET FN Whse. Receipt P. Header";
    begin
        Clear(TotalQty);
        BETFNWhseRcptFreightL.Reset();
        BETFNWhseRcptFreightL.SetRange("Document No.", BETFNWhseRcptFreightH."No.");
        if BETFNWhseRcptFreightL.FindSet(false) then
            repeat
                BETFNWhseReceiptPHeader.Get(BETFNWhseRcptFreightL."Whse. Rcpt. Package No.");
                BETFNWhseReceiptPHeader.CalcFields("Total Quantity");
                TotalQty += BETFNWhseReceiptPHeader."Total Quantity";
            until BETFNWhseRcptFreightL.Next() = 0;
    end;
}