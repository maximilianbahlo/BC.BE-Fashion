/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
report 5407830 "BET FN Collective Invoice List"
{
    // BB DP 28.05.15 - HB Caption entfernt
    // BB DP 28.09.15 - Layout: Seitenränder unten/oben ergänzt
    //                - Layout: Rechnungslistennr. wird im Kopf angedruckt
    //                      - Layout angepasst

    ApplicationArea = All;
    Extensible = true;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/CollectiveInvoiceList.rdlc';

    Caption = 'Collective Invoice List';
    PreviewMode = PrintLayout;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN Collective Inv Lt Hdr" = r,
                      tabledata "BET FN Collective Inv Lt Ln" = r,
                      tabledata "Company Information" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata Customer = r;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number);
            MaxIteration = 1;
            column(FORMAT_WORKDATE_0_4_; Format(WorkDate(), 0, 4))
            {
            }
            column(CompInfo_GT_Name; CompInfo_GT.Name)
            {
            }

            trigger OnPreDataItem()
            begin
                CompInfo_GT.Get();
            end;
        }
        dataitem("Collective Invoice List Header"; "BET FN Collective Inv Lt Hdr")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
            dataitem("Invoice List Line"; "BET FN Collective Inv Lt Ln")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");
                column(DocumentNo_InvoiceListLine; "Invoice List Line"."Document No.")
                {
                }
                column(LineNo_InvoiceListLine; "Invoice List Line"."Line No.")
                {
                }
                column(SourceDocumentType_InvoiceListLine; "Invoice List Line"."Source Document Type")
                {
                }
                column(SourceDocumentNo_InvoiceListLine; "Invoice List Line"."Source Document No.")
                {
                }
                column(Amount_InvoiceListLine; "Invoice List Line".Amount)
                {
                }
                column(TaxAmount_InvoiceListLine; "Invoice List Line"."Tax Amount")
                {
                }
                column(SourceDocumentDate_InvoiceListLine; "Invoice List Line"."Source Document Date")
                {
                }
                column(SelltoCustomerNo_InvoiceListLine; "Invoice List Line"."Sell-to Customer No.")
                {
                }
                column(BilltoCustomerNo_InvoiceListLine; "Invoice List Line"."Bill-to Customer No.")
                {
                }
                column(AmountIncludingVAT_InvoiceListLine; "Invoice List Line"."Amount Including VAT")
                {
                }
                column(AssociationNo_InvoiceListLine; "Invoice List Line"."Association No.")
                {
                }
                column(CurrencyCode_InvoiceListLine; "Invoice List Line"."Currency Code")
                {
                }
                column(SourceDocTypeChar_G; SourceDocTypeChar_G)
                {
                }
                column(CurrencyCode_G; CurrencyCode_G)
                {
                }
                column(CompanyInformationCity; CompanyInformation_GT.City)
                {
                }
                column(CompanyInformationPostCode; CompanyInformation_GT."Post Code")
                {
                }
                column(CompanyInformationAddress; CompanyInformation_GT.Address)
                {
                }
                column(CompanyInformationVATRegistrationNo; CompanyInformation_GT."VAT Registration No.")
                {
                }
                column(CompanyInformationUIDNumber; CompanyInformation_GT."VAT Registration No.")
                {
                }
                column(CompanyInformationRegistrationNo; CompanyInformation_GT."Registration No.")
                {
                }
                column(CompanyInformationName; CompanyInformation_GT.Name)
                {
                }
                column(CustAddr10; CustAddr[10])
                {
                }
                column(CustAddr9; CustAddr[9])
                {
                }
                column(CustAddr8; CustAddr[8])
                {
                }
                column(CustAddr7; CustAddr[7])
                {
                }
                column(CustAddr6; CustAddr[6])
                {
                }
                column(CustAddr5; CustAddr[5])
                {
                }
                column(CustAddr4; CustAddr[4])
                {
                }
                column(CustAddr3; CustAddr[3])
                {
                }
                column(CustAddr2; CustAddr[2])
                {
                }
                column(CustAddr1; CustAddr[1])
                {
                }
                dataitem(Customer; Customer)
                {
                    DataItemLink = "No." = field("Bill-to Customer No.");
                    DataItemTableView = sorting("No.");
                    column(Name_Customer; Customer.Name)
                    {
                    }
                    column(Address_Customer; Customer.Address)
                    {
                    }
                    column(City_Customer; Customer.City)
                    {
                    }
                    column(AssociationSortCode_Customer; CustOPPAssSortCode_G)
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    //LCY einsetzen, falls Feld leer
                    if "Currency Code" = '' then begin
                        GeneralLedgerSetup_GT.TestField("LCY Code");
                        CurrencyCode_G := GeneralLedgerSetup_GT."LCY Code"
                    end else
                        CurrencyCode_G := "Invoice List Line"."Currency Code";

                    //Documenttyp pruefen
                    if "Source Document Type" = "Source Document Type"::Invoice then
                        SourceDocTypeChar_G := 'R'
                    else begin
                        SourceDocTypeChar_G := 'G';
                        //Beträge negieren bei Gutschrift
                        "Amount Including VAT" := "Amount Including VAT" * (-1);
                        "Tax Amount" := "Tax Amount" * (-1);
                    end;

                    //Adresse formatieren
                    FormatAddr.Company(CustAddr, CompanyInformation_GT);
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
        InvoiceList_CaptionLbl = 'Invoice List';
        CustomerNo_CaptionLbl = 'Customer No.';
        CustomerName_CaptionLbl = 'Name';
        CustomerCity_CaptionLbl = 'City';
        DocumentType_CaptionLbl = 'Doc. Type';
        DocumentNo_CaptionLbl = 'Doc. No.';
        DocumentDate_CaptionLbl = 'Doc. Date';
        TaxAmount_CaptionLbl = 'Tax Amount';
        Amount_CaptionLbl = 'Amount';
        Association_CaptionLbl = 'Association';
        CurrencyCode_CaptionLbl = 'Currency';
        ILN_CaptionLbl = 'GLN';
        TaxNo_CaptionLbl = 'Registration No.';
        UIDNo_CaptionLbl = 'UID No.';
        Page_CaptionLbl = 'Page';
        MemberNo_CaptionLbl = 'Member No.';
        Total_CaptionLbl = 'Total';
    }

    trigger OnPreReport()
    begin
        GeneralLedgerSetup_GT.Get();
        CompanyInformation_GT.Get();
        EDISetup.Get();
    end;

    var
        EDISetup: Record "BET FN EDI Setup";
        CompanyInformation_GT: Record "Company Information";
        CompInfo_GT: Record "Company Information";
        GeneralLedgerSetup_GT: Record "General Ledger Setup";
        FormatAddr: Codeunit "Format Address";
        CurrencyCode_G: Code[10];
        CustOPPAssSortCode_G: Code[10];
        SourceDocTypeChar_G: Text[1];
        CustAddr: array[10] of Text[50];
}

