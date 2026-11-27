namespace BeTerna.Fashion.Commission.Reporting;

using BeTerna.Fashion.Commission.Document;
using Microsoft.Sales.Archive;
using Microsoft.Sales.Document;
using Microsoft.Sales.History;
using System.Utilities;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
report 5595063 ClearCommissionCode
{
    ApplicationArea = All;
    UsageCategory = None;
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "Return Receipt Header" = r,
        tabledata "Return Receipt Line" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Cr.Memo Line" = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Header Archive" = r,
        tabledata "Sales Invoice Header" = r,
        tabledata "Sales Invoice Line" = r,
        tabledata "Sales Shipment Header" = r,
        tabledata "Sales Shipment Line" = r;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = sorting("Document Type", "No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Code",'');
                CurrReport.Break();
            end;
        }
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            DataItemTableView = sorting("No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Code",'');
                //ModifyAll("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Invoice Line"; "Sales Invoice Line")
        {
            DataItemTableView = sorting("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            DataItemTableView = sorting("No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Code",'');
                //ModifyAll("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
        {
            DataItemTableView = sorting("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("No. of Commission Lines",false);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Shipment Header"; "Sales Shipment Header")
        {
            DataItemTableView = sorting("No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Code",'');
                //ModifyAll("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Shipment Line"; "Sales Shipment Line")
        {
            DataItemTableView = sorting("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Sales Header Archive"; "Sales Header Archive")
        {
            DataItemTableView = sorting("Document Type", "No.", "Doc. No. Occurrence", "Version No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Code",'');
                //ModifyAll("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Return Receipt Header"; "Return Receipt Header")
        {
            DataItemTableView = sorting("No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Code",'');
                //ModifyAll("Commission Calculated",false);
                CurrReport.Break();
            end;
        }
        dataitem("Return Receipt Line"; "Return Receipt Line")
        {
            DataItemTableView = sorting("Document No.", "Line No.");

            trigger OnPreDataItem()
            begin
                //ModifyAll("Commission Calculated",false);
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
    var
        ConfirmManagement: Codeunit "Confirm Management";
        AreYouSureQst: Label 'Are you sure?';
    begin
        if not ConfirmManagement.GetResponse(AreYouSureQst, false) then
            Error('');
    end;

    trigger OnPreReport()
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ClearProvisionCodeQst: Label 'Should the commission code field be emptied on all documents?';
    begin
        if not ConfirmManagement.GetResponse(ClearProvisionCodeQst, false) then
            Error('');
    end;
}

