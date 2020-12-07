/// <summary>
/// [commission]
/// Modules: 
/// </summary>
report 5079200 "BET FN Clear Commission Code"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = SORTING("Document Type", "No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Code",'');
                CurrReport.Break();
            end;
        }
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = SORTING("No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Code",'');
                //MODIFYALL("Commission Calculated",FALSE);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Invoice Line"; "Sales Invoice Line")
        {
            DataItemTableView = SORTING("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Calculated",FALSE);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            DataItemTableView = SORTING("No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Code",'');
                //MODIFYALL("Commission Calculated",FALSE);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
        {
            DataItemTableView = SORTING("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("No. of Commission Lines",FALSE);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Shipment Header"; "Sales Shipment Header")
        {
            DataItemTableView = SORTING("No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Code",'');
                //MODIFYALL("Commission Calculated",FALSE);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Shipment Line"; "Sales Shipment Line")
        {
            DataItemTableView = SORTING("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Calculated",FALSE);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Header Archive"; "Sales Header Archive")
        {
            DataItemTableView = SORTING("Document Type", "No.", "Doc. No. Occurrence", "Version No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Code",'');
                //MODIFYALL("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Return Receipt Header"; "Return Receipt Header")
        {
            DataItemTableView = SORTING("No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Code",'');
                //MODIFYALL("Commission Calculated",FALSE);
                CurrReport.Break();
            end;
        }
        dataitem("Return Receipt Line"; "Return Receipt Line")
        {
            DataItemTableView = SORTING("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //MODIFYALL("Commission Calculated",FALSE);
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
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        if not Confirm('wirklich?') then
            Error('');
    end;

    trigger OnPreReport()
    begin
        if not Confirm('Soll auf ALLEN Belegen das Feld Provisionscode geleert werden?') then
            Error('');
    end;
}

