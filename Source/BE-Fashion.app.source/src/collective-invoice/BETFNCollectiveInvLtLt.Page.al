/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407839 "BET FN Collective Inv Lt Lt"
{
    // beterna MTH 11.10.2018 Objekt erstellt

    ApplicationArea = All;
    Caption = 'Collective Invoice Lists';
    CardPageID = "BET FN Collective Inv Lt Crd";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Collective Inv Lt Hdr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Association No."; "Association No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Association No.';
                }
                field("Date Filter"; "Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Filter.';
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field(Canceled; Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is canceled.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
            }
        }
    }

    actions
    {
    }
}

