report 5079214 "BET FN Cons. Cleanup Filter"
{
    UsageCategory = None;
    Caption = 'Consignment Cleanup Filter';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata Item = r;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "Date Filter";

            trigger OnPreDataItem()
            var
                VendorNoMustNoBeEmptyErr: Label 'Vendor No. must not be empty.';
                PostingDateMustNoBeEmptyErr: Label 'Posting Date must not be empty.';
                DateFilterMustNotBeEmptyErr: Label 'Date Filter must not be empty.';
            begin
                if VendorNo = '' then
                    Error(VendorNoMustNoBeEmptyErr);

                if PostingDate = 0D then
                    Error(PostingDateMustNoBeEmptyErr);

                if Item.GetFilter("Date Filter") = '' then
                    Error(DateFilterMustNotBeEmptyErr);

                Canceled := false;
                CurrReport.Break(); // just for prefiltering
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Consigment cleanup parameters';
        AboutText = 'Set the parameters for consignment cleanup';
        Caption = 'Consigment cleanup parameters';

        layout
        {
            area(Content)
            {
                group(General)
                {
                    ShowCaption = false;

                    field(VendorField; VendorNo)
                    {
                        Caption = 'Vendor No.';
                        ApplicationArea = All;
                        ToolTip = 'Vendor No.';
                        TableRelation = Vendor."No." where("BET FN Retail Consignment Type" = const("Consignment (Inventory)"));
                        Editable = not FromVendor;
                    }

                    field(PostingDateField; PostingDate)
                    {
                        Caption = 'Posting Date';
                        ApplicationArea = All;
                        ToolTip = 'Posting Date';
                    }

                    field(VendorInvoiceNoField; VendorInvoiceNo)
                    {
                        Caption = 'Vendor Invoice No.';
                        ApplicationArea = All;
                        ToolTip = 'Vendor Invoice No.';

                        trigger OnValidate()
                        var
                            BETFNConsCleanupMgt: Codeunit "BET FN Cons. Cleanup Mgt.";
                        begin
                            if VendorInvoiceNo = '' then
                                exit;

                            if not BETFNConsCleanupMgt.CheckVendorDocumentNo(VendorNo, Enum::"Purchase Document Type"::"Invoice", VendorInvoiceNo) then
                                Error(VendorDocumentNoAlreadyUsedErr, VendorInvoiceNo, VendorNo, Enum::"Purchase Document Type"::"Invoice");
                        end;
                    }
                    field(VendorCreditMemoNoField; VendorCreditMemoNo)
                    {
                        Caption = 'Vendor Credit Memo No.';
                        ApplicationArea = All;
                        ToolTip = 'Vendor Credit Memo No.';

                        trigger OnValidate()
                        var
                            BETFNConsCleanupMgt: Codeunit "BET FN Cons. Cleanup Mgt.";
                        begin
                            if VendorCreditMemoNo = '' then
                                exit;

                            if not BETFNConsCleanupMgt.CheckVendorDocumentNo(VendorNo, Enum::"Purchase Document Type"::"Credit Memo", VendorCreditMemoNo) then
                                Error(VendorDocumentNoAlreadyUsedErr, VendorCreditMemoNo, VendorNo, Enum::"Purchase Document Type"::"Credit Memo");
                        end;
                    }
                }
            }
        }
    }

    var
        VendorNo: Code[20];
        PostingDate: Date;
        VendorInvoiceNo: Code[20];
        VendorCreditMemoNo: Code[20];
        FromVendor: Boolean;
        Canceled: Boolean;
        VendorDocumentNoAlreadyUsedErr: Label 'Vendor Document No. %1 is already used for vendor no. %2 and document type %3.', Comment = '%1 vendor document no., %2 vendor no., %3 document type';

    trigger OnInitReport()
    begin
        Canceled := true;
    end;

    procedure SetParameters(VendorNo2: Code[20]; PostingDate2: Date; VendorInvoiceNo2: Code[20]; VendorCreditMemoNo2: Code[20]; FromVendor2: Boolean)
    begin
        VendorNo := VendorNo2;
        PostingDate := PostingDate2;
        VendorInvoiceNo := VendorInvoiceNo2;
        VendorCreditMemoNo := VendorCreditMemoNo2;
        FromVendor := FromVendor2;
    end;

    procedure IsCanceled(): Boolean
    begin
        exit(Canceled);
    end;

    procedure GetData(var VendorNo2: Code[20]; var PostingDate2: Date; var VendorInvoiceNo2: Code[20]; var VendorCreditMemoNo2: Code[20]; var DateFilter: Text)
    begin
        VendorNo2 := VendorNo;
        PostingDate2 := PostingDate;
        VendorInvoiceNo2 := VendorInvoiceNo;
        VendorCreditMemoNo2 := VendorCreditMemoNo;
        DateFilter := Item.GetFilter("Date Filter");
    end;
}