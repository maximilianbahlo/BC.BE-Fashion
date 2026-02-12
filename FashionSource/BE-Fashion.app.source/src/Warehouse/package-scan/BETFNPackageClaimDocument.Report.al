/// <summary>
/// [package-scan]
/// Modules: 
/// </summary>
report 5079205 "BET FN Package Claim Document"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/PackageClaimDocument.rdlc';

    Caption = 'Package Claim confirmation';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Package Header Archive" = r,
                      tabledata "BET FN Package Line Archive" = r,
                      tabledata "BET FN Package Scan Hdr Arch" = r,
                      tabledata "BET FN Package Scan Line Arch" = r,
                      tabledata "Company Information" = r,
                      tabledata "Item" = r;

    dataset
    {
        dataitem("Package Scan Header Archive"; "BET FN Package Scan Hdr Arch")
        {
            RequestFilterFields = "No.";
            DataItemTableView = where("Document Type" = const(Claim));

            column(No_ScanHeader; "No.") { }

            dataitem(SingleRowData; "Integer")
            {
                DataItemTableView = sorting(Number) where(Number = const(1));

                column(CompanyAddr1; CompanyAddr_G[1]) { }
                column(CompanyAddr2; CompanyAddr_G[2]) { }
                column(CompanyAddr3; CompanyAddr_G[3]) { }
                column(CompanyAddr4; CompanyAddr_G[4]) { }
                column(CompanyAddr5; CompanyAddr_G[5]) { }
                column(CompanyAddr6; CompanyAddr_G[6]) { }
                column(CompanyAddr7; CompanyAddr_G[7]) { }
                column(CompanyAddr8; CompanyAddr_G[8]) { }
                column(ArchiveDate_Header; "Package Scan Header Archive"."Archived at Date") { }
            }
            dataitem("Package Scan Line Archive"; "BET FN Package Scan Line Arch")
            {
                DataItemLink = "Document No." = field("No."), "Document Type" = field("Document Type");
                DataItemTableView = sorting("Document No.", "Document Type", "Line No.");

                column(ConsigneeAddr1; ConsigneeAddr[1]) { }
                column(ConsigneeAddr2; ConsigneeAddr[2]) { }
                column(ConsigneeAddr3; ConsigneeAddr[3]) { }
                column(ConsigneeAddr4; ConsigneeAddr[4]) { }
                column(ConsigneeAddr5; ConsigneeAddr[5]) { }
                column(ConsigneeAddr6; ConsigneeAddr[6]) { }
                column(ConsigneeAddr7; ConsigneeAddr[7]) { }
                column(ConsigneeAddr8; ConsigneeAddr[8]) { }
                column(PackageNo_Line; "Package Scan Line Archive"."Package No.") { IncludeCaption = true; }
                column(TrackingID_Line; "Package Scan Line Archive"."Tracking ID") { IncludeCaption = true; }
                column(Weight_Line; "Package Scan Line Archive".Weight) { IncludeCaption = true; }
                column(CustomerNo_Line; "Package Scan Line Archive"."Destination No.") { }
                column(ShipToCode_Line; "Package Scan Line Archive"."Ship-to Code") { }

                dataitem("Package Line Archive"; "BET FN Package Line Archive")
                {
                    DataItemLinkReference = "Package Scan Line Archive";
                    DataItemLink = "Document No." = field("Package No.");
                    DataItemTableView = sorting("Document No.", "Line No.");
                    CalcFields = "Colour Description";

                    column(LineNo_PackageLine; "Package Line Archive"."Line No.") { }
                    column(ItemNo_PackageLine; "Package Line Archive"."Item No.") { }
                    column(SizeRun_PackageLine; "Package Line Archive"."Size Run") { }
                    column(Size_PackageLine; "Package Line Archive".Size) { }
                    column(Colour_PackageLine; "Package Line Archive".Colour) { }
                    column(ColourDescription_PackageLine; "Package Line Archive"."Colour Description") { }
                    column(Quantity_PackageLine; "Package Line Archive".Quantity) { IncludeCaption = true; }
                    column(Description_Item; Item.Description) { }

                    trigger OnAfterGetRecord()
                    begin
                        Item.Get("Package Line Archive"."Item No.");
                    end;
                }

                trigger OnAfterGetRecord()
                var
                    BETFNPackageHeaderArchive: Record "BET FN Package Header Archive";
                    FormatAddressFunctions_LC: Codeunit "BET FN Format Address Funcs";
                begin
                    BETFNPackageHeaderArchive.Get("Package Scan Line Archive"."Package No.");

                    Clear(ConsigneeAddr);
                    Clear(FormatAddressFunctions_LC);
                    FormatAddressFunctions_LC.PackageArchiveShipToAddr_FN(ConsigneeAddr, BETFNPackageHeaderArchive);
                end;
            }
        }
    }

    labels
    {
        Page_Lbl = 'Page';
        Consignee_Lbl = 'Consignee:';
        PackageClaim_Lbl = 'Confirmation of Package Claim';
        SizeRun_Lbl = 'SR';
        Colour_Lbl = 'Colour';
        ItemNo_Lbl = 'Item No.';
        kg_Lbl = 'kg';
        Total_Lbl = 'Total:';
        DateSignature_Lbl = 'Date, signature';
        Description_Lbl = 'Description';
        Size_Lbl = 'Size';
    }

    trigger OnPreReport()
    var
        FormatAddr_LC: Codeunit "Format Address";
    begin
        CompanyInformation.Get();

        Clear(FormatAddr_LC);
        FormatAddr_LC.Company(CompanyAddr_G, CompanyInformation);
    end;

    var
        CompanyInformation: Record "Company Information";
        Item: Record Item;
        CompanyAddr_G: array[8] of Text[50];
        ConsigneeAddr: array[8] of Text[50];
}

