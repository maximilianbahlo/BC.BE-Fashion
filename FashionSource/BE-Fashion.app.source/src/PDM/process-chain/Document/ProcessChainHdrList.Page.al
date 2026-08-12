namespace BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.Interface;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;

/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407654 "Process Chain Hdr List"
{
    AccessByPermission = tabledata "Process Chain Hdr" = R;
    ApplicationArea = All;
    Caption = 'Process Chains';
    PageType = List;
    SourceTable = "Process Chain Hdr";
    UsageCategory = Lists;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Extensible = true;
    CardPageId = "Process Chain Hdr Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Base Calendar Code"; Rec."Base Calendar Code")
                {
                }

                field("Date Calculation Direction"; Rec."Date Calculation Direction")
                {
                }
                field("Task Sequence"; Rec."Task Sequence")
                {
                }
                field("Start / End Date Calculation"; Rec."Start/End Date for Calculation")
                {
                }
                field("Source No."; Rec."Source No.")
                {
                }
            }
        }
    }
}
