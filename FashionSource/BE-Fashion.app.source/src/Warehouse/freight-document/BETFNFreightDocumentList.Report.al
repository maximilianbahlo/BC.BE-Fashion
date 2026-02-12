/// <summary>
/// [freight-document]
/// Modules: 
/// </summary>
report 5079332 "BET FN Freight Document List"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = 'layout/FreightDocumentList.rdlc';
    Caption = 'Load List';
    PreviewMode = PrintLayout;
    Extensible = true;
    Permissions = tabledata "BET FN Freight Doc Hdr Arch" = rm,
                      tabledata "BET FN Freight Doc Ln Arch" = r;

    dataset
    {
        dataitem("Freight DocumentHeader Archive"; "BET FN Freight Doc Hdr Arch")
        {
            column(DocumenCaption; StrSubstNo(DocumentCaption_G))
            {
            }
            column(PageCaption; PageCaptionCapLbl)
            {
            }
            column(No_LoadListHeader; "No.")
            {
            }
            column(Description_LoadListHeader; Description)
            {
            }
            column(ShippingAgentCode_LoadListHeader; "Shipping Agent Code")
            {
            }
            column(ShippingAgentServiceCode_LoadListHeader; "Shipping Agent Service Code")
            {
            }
            column(ShippingAgentName_LoadListHeader; "Shipping Agent Name")
            {
            }
            column(TotalQuantity_LoadListHeader; "Total Quantity")
            {
            }
            column(TotalWeight_LoadListHeader; "Total Weight")
            {
            }
            column(Licenseplatetruck_LoadListHeader; "License plate truck")
            {
            }
            column(SealNumber_LoadListHeader; "Seal Number")
            {
            }
            column(ShippingAgentCapLbl; ShippingAgentCapLbl)
            {
            }
            column(TotalWeightCapLbl; TotalWeightCapLbl)
            {
            }
            column(TotalQtyCapLbl; TotalQtyCapLbl)
            {
            }
            column(SignCapLbl; SignCapLbl)
            {
            }
            column(Line_CustNoCapLbl; CustNoCapLbl)
            {
            }
            column(Line_CustNameCapLbl; CustNameCapLbl)
            {
            }
            column(Line_QtyCap; QtyCapLbl)
            {
            }
            column(DateCApLbl; DateCApLbl)
            {
            }
            column(PrintDate_G; Format(PrintDate_G, 0, 4))
            {
            }
            column(Line_WeightCap; WeightCapLbl)
            {
            }
            column(Line_DocCap; DocCapLbl)
            {
            }
            column(Line_TypeCap; TypeCapLbl)
            {
            }
            column(SealNumberCap; SealNumberCapLbl)
            {
            }
            column(LicenseplatetruckCap; LicenseplatetruckCapLbl)
            {
            }
            column(Line_LogisticDocCapLbl; LogisticDocCapLbl)
            {
            }
            dataitem("Freight Document Line Archive"; "BET FN Freight Doc Ln Arch")
            {
                DataItemLink = "Document No." = field("No.");
                column(DocumentNo_LoadListLine; "Document No.")
                {
                }
                column(LineNo_LoadListLine; "Line No.")
                {
                }
                column(Type_LoadListLine; Format(Type))
                {
                }
                column(SourceNo_LoadListLine; "Source No.")
                {
                }
                column(DestinationNo_LoadListLine; "Destination No.")
                {
                }
                column(DestinationName_LoadListLine; "Destination Name")
                {
                }
                column(FreightDocumentLine_LogisticDocument; "Logistic Document")
                {
                }
                column(Quantity_LoadListLine; Quantity)
                {
                }
                column(Weight_LoadListLine; Weight)
                {
                }
            }

            trigger OnAfterGetRecord()
            var
                LoadListTxt: Label 'Load List %1', Comment = '%1';
            begin
                DocumentCaption_G := LoadListTxt;
                if not CurrReport.Preview() then
                    if "Printed by user" = '' then begin
                        Validate("Printed by user", UserId());
                        Modify();
                    end;

                PrintDate_G := WorkDate();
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
    }

    var
        PrintDate_G: Date;
        CustNameCapLbl: Label 'Cust.Name';
        CustNoCapLbl: Label 'Cust.No.';
        DateCApLbl: Label 'Date:';
        DocCapLbl: Label 'Document No.';
        LicenseplatetruckCapLbl: Label 'License plate truck:';
        LogisticDocCapLbl: Label 'Logistic No.';
        PageCaptionCapLbl: Label 'Page %1 of %2', Comment = '%1 %2';
        QtyCapLbl: Label 'Quantity';
        SealNumberCapLbl: Label 'Seal Number:';
        ShippingAgentCapLbl: Label 'Agent:';
        SignCapLbl: Label 'signature:';
        TotalQtyCapLbl: Label 'Total Quantity';
        TotalWeightCapLbl: Label 'Total Weight:';
        TypeCapLbl: Label 'Type';
        WeightCapLbl: Label 'Weight';
        DocumentCaption_G: Text;
}

